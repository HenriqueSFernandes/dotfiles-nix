#!/usr/bin/env python3
"""Publish T3 Code thread status into PhoneBox's push store.

T3 Code has no PhoneBox integration: ersinkoc/phonebox#819 is an approved but
unstarted design, blocked on T3 shipping `t3 project list --json` (the CLI only
has add/remove/rename, so there is no way to enumerate projects, and
`thread list` still needs --project).

This fills the gap from the outside. It reads the project roots from T3's own
state database, asks the documented `t3 thread list --json` host-scripting
interface for each project's threads, and POSTs a compact snapshot to the
agent's webhook API as the pushed value "t3sessions". A Custom HTML widget
renders it; nothing else changes.

Everything stays on the machine: the database is opened read-only, the CLI
talks to the local server, and the agent is on 127.0.0.1.
"""

import http.client
import json
import os
import re
import signal
import sqlite3
import subprocess
import sys
import time

HOME = os.path.expanduser("~")
T3_BIN = os.environ.get("T3_BIN", os.path.join(HOME, ".t3", "bin", "t3"))
T3_USERDATA = os.path.join(HOME, ".t3", "userdata")
STATE_DB = os.path.join(T3_USERDATA, "statev2.sqlite")
DB_URI = f"file:{STATE_DB}?mode=ro"
RUNTIME_JSON = os.path.join(T3_USERDATA, "server-runtime.json")
PHONEBOX_CFG = os.path.join(HOME, ".config", "PhoneBox")

# The pushed value's key is a plain slug: it is part of a URL path.
KEY = re.sub(r"[^A-Za-z0-9_-]", "", os.environ.get("PHONEBOX_PUSH_KEY", "t3sessions"))[:40] or "t3sessions"

# The CLI's statuses, reduced to what the panel draws.
STATUS = {
    "running": "busy",
    "completed": "done",
    "interrupted": "done",
    "failed": "failed",
    "idle": "idle",
}
ORDER = {"waiting": 0, "busy": 1, "failed": 2, "idle": 3, "done": 4}

MAX_THREADS = 15
RECENT_MS = 24 * 3600 * 1000
EMPTY = {"waiting": 0, "busy": 0, "failed": 0, "idle": 0, "done": 0}


def positive_int(value, fallback):
    try:
        number = int(value)
    except (TypeError, ValueError):
        return fallback
    return number if number > 0 else fallback


INTERVAL = positive_int(os.environ.get("T3_SESSIONS_INTERVAL"), 5)


def log(message):
    print(message, file=sys.stderr, flush=True)


def phonebox_port():
    """The port the running agent listens on; both files are plain numbers."""
    for name in ("running-port", "last-port"):
        try:
            with open(os.path.join(PHONEBOX_CFG, name), encoding="utf-8") as handle:
                value = handle.read().strip()
        except OSError:
            continue
        if value.isdigit():
            port = positive_int(value, 0)
            if 0 < port < 65536:
                return port
    return None


def t3_running():
    """A T3 Code server records its pid; without one the CLI has nothing to ask."""
    try:
        with open(RUNTIME_JSON, encoding="utf-8") as handle:
            pid = positive_int(json.load(handle).get("pid"), 0)
        if pid <= 0:
            return False
        os.kill(pid, 0)
        return True
    except (OSError, ValueError, TypeError, json.JSONDecodeError):
        return False


def projects():
    """T3 keeps its projects here; `t3 project list` does not exist (<= 0.1.15)."""
    found = []
    try:
        connection = sqlite3.connect(DB_URI, uri=True, timeout=5)
        try:
            rows = list(
                connection.execute(
                    "select title, workspace_root from projection_projects"
                    " where deleted_at is null and archived_at is null"
                    " order by updated_at desc"
                )
            )
        finally:
            connection.close()
    except sqlite3.Error as error:
        log(f"state database unreadable ({error}); using T3_PROJECTS only")
        rows = []
    for title, root in rows:
        if root and os.path.isdir(root):
            found.append((title or os.path.basename(root), root))
    for root in os.environ.get("T3_PROJECTS", "").split(os.pathsep):
        if root and os.path.isdir(root) and all(root != r for _, r in found):
            found.append((os.path.basename(root.rstrip("/")) or root, root))
    return found


def pending():
    """Approvals and questions a thread is waiting on, which `thread list` omits."""
    counts = {}
    try:
        connection = sqlite3.connect(DB_URI, uri=True, timeout=5)
        try:
            rows = list(
                connection.execute(
                    "select thread_id, coalesce(pending_approval_count, 0),"
                    " coalesce(pending_user_input_count, 0) from projection_threads"
                )
            )
        finally:
            connection.close()
    except sqlite3.Error:
        return counts
    for thread_id, approvals, inputs in rows:
        if approvals or inputs:
            counts[thread_id] = approvals + inputs
    return counts


def threads_for(root):
    try:
        result = subprocess.run(
            [T3_BIN, "thread", "list", "--json", "--project", root],
            capture_output=True, text=True, timeout=10,
        )
    except (OSError, subprocess.TimeoutExpired) as error:
        log(f"{root}: {error}")
        return []
    if result.returncode != 0:
        log(f"{root}: t3 exited {result.returncode}: {result.stderr.strip()[:200]}")
        return []
    try:
        threads = json.loads(result.stdout or "[]")
    except json.JSONDecodeError as error:
        log(f"{root}: {error}")
        return []
    return threads if isinstance(threads, list) else []


def updated_ms(thread):
    stamp = thread.get("updatedAt") or ""
    try:
        return int(time.mktime(time.strptime(stamp[:19], "%Y-%m-%dT%H:%M:%S")) * 1000)
    except (ValueError, TypeError):
        return 0


def snapshot():
    now = int(time.time() * 1000)
    waiting = pending()
    rows = []
    for name, root in projects():
        for thread in threads_for(root):
            thread_id = thread.get("threadId")
            if not thread_id:
                continue
            status = STATUS.get(thread.get("status") or "", "idle")
            asked = waiting.get(thread_id, 0)
            if asked and status in ("busy", "idle"):
                status = "waiting"
            updated = updated_ms(thread)
            if status in ("done", "idle") and now - updated > RECENT_MS:
                continue
            rows.append({
                "id": thread_id,
                "title": thread.get("title") or "Untitled",
                "status": status,
                "model": thread.get("model"),
                "project": name,
                "updatedAt": updated,
                "waiting": asked,
                "link": thread.get("link"),
            })
    rows.sort(key=lambda row: (ORDER.get(row["status"], 9), -row["updatedAt"]))
    rows = rows[:MAX_THREADS]
    counts = dict(EMPTY)
    for row in rows:
        counts[row["status"]] = counts.get(row["status"], 0) + 1
    return {"updatedAt": now, "counts": counts, "threads": rows}


def publish(payload):
    """POST to the local agent. A plain loopback connection, so no URL and no
    scheme: there is no way for this to reach anything but 127.0.0.1."""
    port = phonebox_port()
    if port is None:
        log("no PhoneBox agent port; is the agent running?")
        return
    connection = http.client.HTTPConnection("127.0.0.1", port, timeout=10)
    try:
        connection.request(
            "POST",
            f"/api/push/{KEY}",
            body=json.dumps(payload).encode(),
            headers={"Content-Type": "application/json"},
        )
        connection.getresponse().read()
    except (OSError, http.client.HTTPException) as error:
        log(f"push failed: {error}")
    finally:
        connection.close()


def main():
    signal.signal(signal.SIGTERM, lambda *_: sys.exit(0))
    while True:
        try:
            if t3_running():
                publish(snapshot())
            else:
                # Nothing to report while T3 Code's server is down; clear stale rows.
                publish({"updatedAt": int(time.time() * 1000), "counts": dict(EMPTY),
                         "threads": [], "offline": True})
        except Exception as error:  # keep the loop alive: one bad poll is not worth dying for
            log(f"t3 sessions: {error}")
        time.sleep(INTERVAL)


if __name__ == "__main__":
    main()

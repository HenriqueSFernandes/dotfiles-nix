# T3 Code thread status on the panel, until PhoneBox grows it itself.
#
# PhoneBox has no T3 Code source (ersinkoc/phonebox#819 is approved but not
# started; it waits on T3 shipping `t3 project list --json`). This runs a small
# poller that reads T3's project list and `t3 thread list --json` and pushes a
# snapshot to the agent's webhook API as the value "t3sessions". A Custom HTML
# widget renders it: take the HTML from ./t3-sessions-widget.html and paste it
# into a Custom HTML card (see the header of that file).
#
# Nothing is written to the machine and no credential is read: T3's state
# database is opened read-only and the CLI talks to the local server.
{ pkgs, ... }:
let
  poller = pkgs.writeScriptBin "t3-sessions" ''
    #!${pkgs.python3.interpreter}
    ${builtins.readFile ./t3-sessions.py}
  '';
in
{
  home.packages = [ poller ];

  systemd.user.services.t3-sessions = {
    Unit = {
      Description = "Publish T3 Code thread status to PhoneBox";
      After = [ "graphical-session.target" ];
    };

    Service = {
      ExecStart = "${poller}/bin/t3-sessions";
      # The poller loops on its own; this only covers a crash.
      Restart = "on-failure";
      RestartSec = 15;
    };

    Install.WantedBy = [ "default.target" ];
  };
}

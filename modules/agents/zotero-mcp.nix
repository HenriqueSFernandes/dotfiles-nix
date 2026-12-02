# Zotero MCP: my Zotero library for agents that do not run on this machine.
#
# Zotero's own HTTP server is hard-wired to 127.0.0.1:23119 (no bind-address
# preference exists, by design), so it cannot be reached from the server that
# runs the assistant. This module leaves Zotero alone and instead exposes the
# MCP layer: `zotero-mcp serve` reads zotero.sqlite locally and speaks
# streamable HTTP on the tailnet, behind a bearer token.
#
# Bound to the tailscale address rather than 0.0.0.0 so the port is never open
# on a LAN the laptop happens to join. A non-loopback bind refuses to start
# without ZOTERO_MCP_AUTH_TOKEN, so the token is required, not optional.
#
# Client side (on the server), with the token from
# `sops -d secrets/secrets.yaml`:
#
#   "zotero": {
#     "type": "http",
#     "url": "http://laptop.time-peacock.ts.net:8000/mcp",
#     "headers": { "Authorization": "Bearer <zotero-mcp-token>" }
#   }
#
# Writes need `zotero-mcp authorize-local` run once by hand (Zotero shows an
# "Always Allow" dialog and the key lands in ~/.config/zotero-mcp/config.json).
# Reads, search, and PDF access work without it.
{
  config,
  inputs,
  pkgs,
  dotfiles,
  # sops-nix runs at the OS level here (modules/system/secrets.nix), so the HM
  # module tree has no `config.sops`; the NixOS module hands its own config in
  # as this special arg (see home-manager's nixos module).
  nixosConfig,
  ...
}:
let
  inherit (pkgs.stdenv.hostPlatform) system;
  inherit (pkgs) lib;

  zoteroMcp = inputs.zotero-mcp.packages.${system}.zotero-mcp;

  port = 8000;
  tokenFile = nixosConfig.sops.secrets.zotero-mcp-token.path;

  # There is deliberately no --token flag upstream (it would show up in the
  # process list), so the secret goes in through the environment. Read at exec
  # time from the sops-nix file, never evaluated into the store.
  serve = pkgs.writeShellScript "zotero-mcp-serve" ''
    set -eu
    ZOTERO_MCP_AUTH_TOKEN="$(cat ${lib.escapeShellArg tokenFile})"
    export ZOTERO_MCP_AUTH_TOKEN
    exec ${lib.getExe zoteroMcp} serve \
      --transport streamable-http \
      --host ${dotfiles.tailscaleIPv4} \
      --port ${toString port}
  '';
in
{
  home.packages = [ zoteroMcp ];

  systemd.user.services.zotero-mcp = {
    Unit = {
      Description = "Zotero MCP server (streamable HTTP on the tailnet)";
      # No After=tailscaled.service: that is a *system* unit, invisible to the
      # user manager. If the tailnet address is not assigned yet the bind
      # fails and Restart=always retries, which reaches the same place.
    };

    Service = {
      ExecStart = serve;
      Environment = [
        "ZOTERO_LOCAL=true"
        # zotero.sqlite lives under ~/Zotero, which the CLI resolves on its
        # own; set ZOTERO_DB_PATH here only if that ever moves.
      ];
      Restart = "always";
      RestartSec = 5;
      # Zotero itself may be closed: SQLite reads still work. Writes need the
      # running Zotero, and fail until it is open again.
    };

    Install.WantedBy = [ "default.target" ];
  };
}

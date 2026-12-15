# AI coding agents.
{ inputs, pkgs, ... }:
{
  imports = [
    ./herdr.nix
    ./pi
    ./t3-sessions.nix
    ./zotero-mcp.nix
  ];

  home.packages = [
    pkgs.opencode
    pkgs.opencode-desktop
    inputs.nix-t3code.packages.${pkgs.stdenv.hostPlatform.system}.t3code
  ];
}

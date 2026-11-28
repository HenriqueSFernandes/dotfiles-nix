# Locale-independent constants and helpers (see lib/default.nix).
{ ... }:
{
  imports = [
    ./identity.nix
    ./links.nix
    ./session.nix
  ];

  programs.home-manager.enable = true;
}

# Packages that exist only to serve apps with no declarative config.
{ ... }:
{
  imports = [
    ./cli.nix
    ./dev.nix
    ./gui.nix
  ];
}

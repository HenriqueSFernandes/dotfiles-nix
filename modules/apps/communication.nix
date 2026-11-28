# Chat and voice clients.
{ pkgs, ... }:
{
  programs.vesktop.enable = true;

  home.packages = [
    pkgs.slack
    pkgs.telegram-desktop
  ];
}

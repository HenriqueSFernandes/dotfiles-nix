# Chat and voice clients.
{ pkgs, ... }:
{
  programs.vesktop.enable = true;

  home.packages = [
    pkgs.concord-tui
    pkgs.slack
    pkgs.telegram-desktop
    pkgs.zulip
  ];
}

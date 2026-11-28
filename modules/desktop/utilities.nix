# Packages that only the Wayland desktop needs (binds and launcher scripts).
{ pkgs, ... }:
{
  home.packages = with pkgs; [
    brightnessctl
    cliphist
    hyprpicker
    libnotify
    wl-clipboard
  ];
}

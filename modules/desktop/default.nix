{ ... }:
{
  imports = [
    ./hyprland
    ./hyprlock.nix
    ./launcher
    ./mime.nix
    ./panel.nix
  ];

  services.hyprsunset.enable = true;
  programs.hyprshot.enable = true;
}

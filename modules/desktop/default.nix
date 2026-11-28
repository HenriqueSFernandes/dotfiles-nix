{ ... }:
{
  imports = [
    ./hyprland
    ./hyprlock.nix
    ./launcher
    ./mime.nix
    ./panel.nix
    ./utilities.nix
  ];

  programs.hyprshot.enable = true;
  services.awww.enable = true;
  services.hyprsunset.enable = true;
}

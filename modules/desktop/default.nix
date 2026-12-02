{ ... }:
{
  imports = [
    ./hyprland
    ./hyprlock.nix
    ./launcher
    ./mime.nix
    ./panel.nix
    ./phonebox
    ./utilities.nix
  ];

  programs.hyprshot.enable = true;
  services.awww.enable = true;
  services.hyprsunset.enable = true;
}

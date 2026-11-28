# Login manager, session type, and keyboard layout.
{ pkgs, ... }:
{
  services.xserver.enable = true;

  services.xserver.xkb = {
    layout = "us";
    options = "caps:escape";
  };

  # GNOME stays disabled; SDDM is the greeter and Hyprland the session.
  services.displayManager.gdm.enable = false;
  services.desktopManager.gnome.enable = true;

  services.displayManager.sddm = {
    enable = true;
    package = pkgs.kdePackages.sddm;
    autoNumlock = true;
  };

  programs.silentSDDM = {
    enable = true;
    theme = "catppuccin-mocha";
  };

  programs.hyprland.enable = true;

  programs.dconf.enable = true;
}

# Devices, disks, and device-level permissions.
{ pkgs, ... }:
{
  services.udisks2.enable = true;
  services.flatpak.enable = true;

  # Power button is handled by the Hyprland powermenu, not logind.
  services.logind.settings.Login.HandlePowerKey = "ignore";

  services.udev.packages = [
    pkgs.platformio-core.udev
    pkgs.openocd
  ];

  services.udev.extraRules = ''
    SUBSYSTEM=="powercap", ACTION=="add", RUN+="${pkgs.coreutils}/bin/chmod a+r /sys/class/powercap/%k/energy_uj"
    SUBSYSTEM=="powercap", ACTION=="add", RUN+="${pkgs.coreutils}/bin/chmod a+r /sys/class/powercap/%k/max_energy_range_uj"
  '';
}

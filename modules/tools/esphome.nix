# ESP32/ESP8266 firmware: the CLI plus the Device Builder dashboard.
#
# The dashboard is a web front-end that shells out to the esphome CLI, so both
# share ~/esphome for configs and ~/.platformio for toolchains — one download,
# and `esphome run` from a terminal compiles the same tree the dashboard shows.
# Bound to localhost: it flashes over USB, no LAN exposure.
#
# Dashboard auth is off (localhost only). To enable it, uncomment the
# EnvironmentFile line and point it at a sops-nix secret holding
# ESPHOME_USERNAME / ESPHOME_PASSWORD.
{ pkgs, ... }:
{
  home.packages = [
    pkgs.esphome
    pkgs.esphome-device-builder
  ];

  systemd.user.services.esphome = {
    Unit.Description = "ESPHome Device Builder dashboard";

    Service = {
      ExecStartPre = "${pkgs.coreutils}/bin/mkdir -p %h/esphome";
      ExecStart = builtins.concatStringsSep " " [
        "${pkgs.esphome-device-builder}/bin/esphome-device-builder"
        "--host 127.0.0.1"
        "--port 6052"
        "--log-level info"
        "%h/esphome"
      ];
      Restart = "on-failure";
      RestartSec = 5;
      # EnvironmentFile = config.sops.secrets.esphome-dashboard.path;
    };

    Install.WantedBy = [ "default.target" ];
  };
}

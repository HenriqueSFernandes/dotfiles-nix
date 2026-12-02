# PhoneBox: turns an old Android phone into a desk panel (PC stats, media,
# AI-coding sessions, touch controls) over USB or Wi-Fi.
#
# Upstream installs with a curl|bash script that unpacks a self-contained .NET
# binary into ~/.local/share/PhoneBox and writes its own systemd user unit, and
# the agent then updates itself from GitHub releases. Here the agent is a
# package (./package.nix) and the unit is declared, so both follow the flake —
# and because the store is read-only, updates come from bumping `version`.
{ pkgs, ... }:
let
  phonebox = pkgs.callPackage ./package.nix { };
in
{
  home.packages = [
    phonebox
    # Helpers the widgets shell out to; upstream's installer would have pulled
    # them from a distro package manager. The unit below finds them on PATH
    # without extra configuration: the systemd user manager already inherits
    # /etc/profiles/per-user/<user>/bin.
    pkgs.android-tools # adb: USB pairing, waking the phone, updating the app
    pkgs.playerctl # Now Playing and its controls
    pkgs.librsvg # rsvg-convert: app icons that ship only as SVG
  ];

  systemd.user.services.phonebox = {
    Unit = {
      Description = "PhoneBox agent (desk panel for an Android phone)";
      After = [ "graphical-session.target" ];
      PartOf = [ "graphical-session.target" ];
    };

    Service = {
      ExecStart = "${phonebox}/bin/PhoneBoxAgent";
      Restart = "on-failure";
      RestartSec = 5;
    };

    Install.WantedBy = [ "default.target" ];
  };
}

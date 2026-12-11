# Networking.
{ pkgs, ... }:
{
  networking.hostName = "ricky-laptop";

  networking.networkmanager = {
    enable = true;
    plugins = with pkgs; [
      networkmanager-openvpn
    ];
  };

  # Blocks network-online.target (and thus docker/graphical.target) waiting
  # for every managed connection — costs ~6s at boot for no benefit.
  # (nixpkgs is older than networking.networkmanager.wait-online, so disable
  # the unit directly instead.)
  systemd.services.NetworkManager-wait-online.enable = false;

  networking.nameservers = [ "1.1.1.1" "1.0.0.1" ];

  services.resolved.enable = true;
  services.tailscale.enable = true;
}

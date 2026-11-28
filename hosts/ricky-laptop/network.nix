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

  networking.nameservers = [ "1.1.1.1" "1.0.0.1" ];

  services.resolved.enable = true;
  services.tailscale.enable = true;
}

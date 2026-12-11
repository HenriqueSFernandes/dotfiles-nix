# Containers and virtual machines.
{ lib, dotfiles, ... }:
{
  virtualisation.docker = {
    enable = true;
    daemon.settings = {
      insecure-registries = [ "172.28.255.200" ];
    };
  };

  # Don't auto-start docker at boot; docker.socket starts it on first use
  # instead, keeping docker.service off the critical chain to graphical.target.
  systemd.services.docker.wantedBy = lib.mkForce [ ];

  users.extraGroups.vboxusers.members = [ dotfiles.username ];
}

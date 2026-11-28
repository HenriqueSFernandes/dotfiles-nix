# Containers and virtual machines.
{ dotfiles, ... }:
{
  virtualisation.docker = {
    enable = true;
    daemon.settings = {
      insecure-registries = [ "172.28.255.200" ];
    };
  };

  users.extraGroups.vboxusers.members = [ dotfiles.username ];
}

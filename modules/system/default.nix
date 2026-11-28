# Everything the OS provides: boot, drivers, services, users.
#
# Host-specific pieces (disk layout, GPU bus IDs, hostname) live in
# hosts/<host>/. Shared services live here so a second machine reuses them.
{ ... }:
{
  imports = [
    ./audio.nix
    ./bluetooth.nix
    ./display.nix
    ./hardware.nix
    ./locale.nix
    ./nix.nix
    ./packages.nix
    ./printing.nix
    ./secrets.nix
    ./users.nix
    ./virtualisation.nix
  ];

  system.stateVersion = "25.11";
}

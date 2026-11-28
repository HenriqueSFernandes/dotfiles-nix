# What this machine is: hardware, boot, drivers, network, and which modules run.
#
# Adding a second machine means copying this directory, swapping hardware.nix,
# and registering it in flake.nix. Everything else is shared.
{ inputs, dotfiles, ... }:
{
  imports = [
    ./boot.nix
    ./graphics.nix
    ./hardware.nix
    ./network.nix

    ../../modules/system

    inputs.home-manager.nixosModules.home-manager
    inputs.silentSDDM.nixosModules.default
    inputs.sops-nix.nixosModules.sops

    {
      home-manager = {
        useGlobalPkgs = true;
        useUserPackages = true;
        extraSpecialArgs = { inherit inputs dotfiles; };
        users.${dotfiles.username} = {
          imports = [
            ../../modules
            inputs.catppuccin.homeModules.catppuccin
            inputs.pi.homeModules.default
          ];
        };
      };
    }
  ];
}

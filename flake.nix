{
  description = "Home Manager configuration of ricky";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    nixpkgs-zotero.url = "github:nixos/nixpkgs/e158d9ed9b51c98974c5e66e1ba1c9e0255fecaa";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    sops-nix = {
      url = "github:Mic92/sops-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nix-t3code.url = "github:limwa/nix-t3code";
    silentSDDM = {
      url = "github:uiriansan/SilentSDDM";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    catppuccin.url = "github:catppuccin/nix";
    nixvim.url = "github:nix-community/nixvim/nixos-25.11";
    zen-browser = {
      url = "github:0xc000022070/zen-browser-flake";
    };
    pi.url = "github:lukasl-dev/pi.nix";
  };

  outputs = inputs@{ nixpkgs, home-manager, catppuccin, silentSDDM, sops-nix, pi, ... }:
    let
      system = "x86_64-linux";
      dotfiles = import ./lib;
      pkgs = import nixpkgs {
        inherit system;
        config.allowUnfree = true;
      };
    in
    {
      lib = dotfiles;
      nixosConfigurations = {
        "ricky-laptop" = nixpkgs.lib.nixosSystem {
          inherit system;
          specialArgs = { inherit inputs dotfiles; };
          modules = [
            ./system/hardware-laptop.nix
            ./system/configuration.nix
            home-manager.nixosModules.home-manager
            silentSDDM.nixosModules.default
            sops-nix.nixosModules.sops
            {
              home-manager.useGlobalPkgs = true;
              home-manager.useUserPackages = true;
              home-manager.extraSpecialArgs = { inherit inputs dotfiles; };
              home-manager.users.ricky = {
                imports = [
                  ./home.nix
                  catppuccin.homeModules.catppuccin
                  pi.homeModules.default
                ];
              };
            }
          ];
        };
      };
    };
}

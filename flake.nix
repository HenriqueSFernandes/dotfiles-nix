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

  outputs = inputs@{ nixpkgs, ... }:
    {
      # Repo-wide constants (user, theme, paths): see lib/default.nix.
      lib = import ./lib;

      nixosConfigurations = {
        # Each host owns its hardware/boot/driver config and imports the
        # shared modules. See hosts/<host>/default.nix.
        "ricky-laptop" = nixpkgs.lib.nixosSystem {
          specialArgs = { inherit inputs; dotfiles = import ./lib; };
          modules = [ ./hosts/ricky-laptop ];
        };
      };
    };
}

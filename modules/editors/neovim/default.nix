{ inputs, ... }:
{
  imports = [
    ./keymaps
    ./options.nix
    ./plugins
    inputs.nixvim.homeModules.nixvim
  ];

  programs.nixvim.enable = true;
  programs.nixvim.nixpkgs.config.allowUnfree = true;
}

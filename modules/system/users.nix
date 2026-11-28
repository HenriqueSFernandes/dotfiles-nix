# The user account.
{ pkgs, dotfiles, ... }:
{
  users.users.${dotfiles.username} = {
    isNormalUser = true;
    shell = pkgs.fish;
    description = dotfiles.username;
    extraGroups = [ "networkmanager" "wheel" "docker" "vboxusers" "dialout" ];
  };

  programs.fish.enable = true;
}

# System-wide packages (available to every user, not just $USER's profile).
{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    kdePackages.qtdeclarative
    kdePackages.qtsvg
    kdePackages.qtmultimedia
    ntfs3g
  ];

  programs.steam.enable = true;
}

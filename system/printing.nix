# Printing and the GTK file manager stack.
{ pkgs, ... }:
{
  services.printing.enable = true;

  services.gvfs.enable = true;
  services.tumbler.enable = true;

  programs.xfconf.enable = true;
  programs.thunar = {
    enable = true;
    plugins = with pkgs; [
      thunar-volman
      thunar-vcs-plugin
      thunar-shares-plugin
      thunar-archive-plugin
      thunar-media-tags-plugin
    ];
  };
}

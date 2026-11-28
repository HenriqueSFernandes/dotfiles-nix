{ pkgs, config, dotfiles, ... }:
let
  inherit (dotfiles) flavor accent;
in
{
  gtk = {
    enable = true;
    theme = {
      name = "catppuccin-${flavor}-${accent}-standard";
      package = pkgs.catppuccin-gtk.override {
        accents = [ accent ];
        size = "standard";
        variant = flavor;
      };
    };

    iconTheme = {
      name = "Papirus-Dark";
      package = pkgs.catppuccin-papirus-folders.override {
        inherit flavor accent;
      };
    };

    gtk4.theme = config.gtk.theme;
  };
}

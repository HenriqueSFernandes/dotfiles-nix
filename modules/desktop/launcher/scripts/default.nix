# Rofi mode helpers exposed on $PATH (they are rofi modes, not standalone apps).
{ pkgs, ... }:
{
  home.packages = [
    (import ./clip-history.nix { inherit pkgs; })
    (import ./hm-search.nix { inherit pkgs; })
    (import ./powermenu.nix { inherit pkgs; })
    (import ./screenshotmenu.nix { inherit pkgs; })
  ];
}

# GUI applications installed as-is.
{ pkgs, ... }:
{
  home.packages = with pkgs; [
    arduino-ide
    file-roller
    fladder
    freecad
    google-chrome
    jetbrains.datagrip
    libreoffice-qt
    openscad
    protege-distribution
    rquickshare
    seahorse
    solaar
    spotifast
    thunderbird
    zapfast
    zathura
    zotero
  ];
}

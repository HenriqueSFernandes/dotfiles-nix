# GUI applications installed as-is.
{ pkgs, ... }:
{
  home.packages = with pkgs; [
    arduino-ide
    deckcraft
    file-roller
    fladder
    freecad
    google-chrome
    gridcraft
    jetbrains.datagrip
    openscad
    pdfcraft
    protege-distribution
    rquickshare
    seahorse
    solaar
    spotifast
    thunderbird
    wordcraft
    zapfast
    zathura
    zotero
  ];
}

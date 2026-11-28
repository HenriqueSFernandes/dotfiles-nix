# Command-line utilities used ad hoc.
{ pkgs, ... }:
{
  home.packages = with pkgs; [
    hunspell
    hunspellDicts.en_US
    hunspellDicts.pt_PT
    jq
    openvpn
    sops
    tldr
    xdg-utils
  ];
}

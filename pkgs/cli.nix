# Command-line utilities used ad hoc.
{ pkgs, ... }:
{
  home.packages = with pkgs; [
    # AI provider quota reader that PhoneBox polls; see ./codexbar.nix.
    (callPackage ./codexbar.nix { })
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

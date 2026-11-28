{ dotfiles, ... }:
let
  inherit (dotfiles) flavor accent;

  # Every program below is declaratively themed the same way: enable + flavor.
  themed = dotfiles.catppuccinFor;
in
{
  catppuccin = {
    enable = true;
    autoEnable = false;
    inherit accent;

    bat = themed "bat";
    btop = themed "btop";
    element-desktop = themed "element-desktop";
    eza = themed "eza";
    fish = themed "fish";
    fzf = themed "fzf";
    ghostty = themed "ghostty";
    hyprlock = themed "hyprlock";
    k9s = themed "k9s";
    lazygit = themed "lazygit";
    vesktop = themed "vesktop";
    yazi = themed "yazi";
    zellij = themed "zellij";

    cursors = {
      enable = true;
      inherit flavor;
      accent = "dark";
    };
  };
}

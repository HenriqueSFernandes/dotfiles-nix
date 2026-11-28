# The rofi window itself: sizes, modes, and labels.
{ ... }:
{
  imports = [
    ./scripts
    ./theme.nix
  ];

  programs.rofi = {
    enable = true;
    settings = {
      show-icons = true;
      terminal = "ghostty";

      modes = [ "drun" "window" "hm:hm-search" "cliphist:clip-history" ];
      display-hm = "   HM Options ";
      display-cliphist = "   Clipboard History ";

      drun-display-format = "{icon} {name}";
      display-drun = "   Apps ";
      display-window = "   Windows ";
    };
  };
}

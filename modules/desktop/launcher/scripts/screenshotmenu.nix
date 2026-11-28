{ pkgs }:
pkgs.writeShellScriptBin "screenshotmenu" ''
  chosen=$(printf "  Area Capture\n  Window Capture\n󰍹  Monitor Capture" \
    | ${pkgs.rofi}/bin/rofi \
      -dmenu \
      -p "  Screenshot " \
      -theme-str 'listview { columns: 1; lines: 3; }')
  case "$chosen" in
    "  Area Capture")     hyprshot -m region ;;
    "  Window Capture")   hyprshot -m window ;;
    "󰍹  Monitor Capture") hyprshot -m output ;;
  esac
''

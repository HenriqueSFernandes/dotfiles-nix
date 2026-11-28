{ pkgs }:
pkgs.writeShellScriptBin "powermenu" ''
  chosen=$(printf "󰌾  Lock\n󰒲  Hibernate\n󰍃  Log Off\n󰑓  Reboot\n󰐥  Power Off" \
  | ${pkgs.rofi}/bin/rofi \
  -dmenu \
  -p "  Power " \
  -theme-str 'listview { columns: 1;
  lines: 5; }')
  case "$chosen" in
  "󰌾  Lock")      hyprlock ;;
  "󰒲  Hibernate") systemctl hibernate ;;
  "󰍃  Log Off")   loginctl terminate-user "$USER" ;;
  "󰑓  Reboot")    systemctl reboot ;;
  "󰐥  Power Off") systemctl poweroff ;;
  esac
''

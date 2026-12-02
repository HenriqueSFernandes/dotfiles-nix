# Wallpaper image. Kept out of lua/20-autostart.lua because the image path must
# be interpolated by Nix.
#
# The daemon is not started here: services.awww (modules/desktop/default.nix)
# runs awww-daemon as a systemd user service on the Wayland session target, and
# provides the package. This file only sets the image.
#
# The `until` loop matters: hyprland.start can fire before that service has
# bound its socket, and `awww img` against a socket that is not up yet fails
# silently, leaving the background black.
{ ... }:
{
  wayland.windowManager.hyprland.extraLuaFiles."15-wallpaper".content = ''
    hl.on("hyprland.start", function()
      hl.exec_cmd("sh -c 'until awww query >/dev/null 2>&1; do sleep 0.1; done; awww img ${../../../assets/wallpapers/cat_pacman.png} --transition-type simple'")
    end)
  '';
}

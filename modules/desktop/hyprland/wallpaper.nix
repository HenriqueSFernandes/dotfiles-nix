# Wallpaper daemon and image. Kept out of lua/20-autostart.lua because the
# image path must be interpolated by Nix.
{ ... }:
{
  wayland.windowManager.hyprland.extraLuaFiles."15-wallpaper".content = ''
    hl.on("hyprland.start", function()
      hl.exec_cmd("swww-daemon")
      hl.exec_cmd("swww img ${../../../assets/wallpapers/cat_pacman.png} --transition-type simple")
    end)
  '';
}

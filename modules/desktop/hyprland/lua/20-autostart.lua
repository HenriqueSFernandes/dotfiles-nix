-- Autostart.
-- See https://wiki.hypr.land/Configuring/Basics/Autostart/
--
-- The wallpaper daemon lives in wallpaper.nix, because its image path has to
-- be a Nix path.

hl.on("hyprland.start", function()
  hl.exec_cmd("wl-paste --watch cliphist store")
end)

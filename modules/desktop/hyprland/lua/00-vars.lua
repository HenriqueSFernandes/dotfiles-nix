-- Shared variables for the Hyprland Lua config.
-- Required by binds.lua and any other module that needs these values.

local M = {}

M.mod = "SUPER"
M.terminal = "ghostty"
M.menu = "rofi -show drun -modi drun"
M.fileManager = "thunar"
M.browser = "zen-beta"

return M

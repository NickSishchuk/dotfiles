-- Toggles you can change from the settings menu (SUPER + Escape, bin/menu-settings).
-- The defaults are here; the menu saves only what you change, to
-- ~/.config/dotfiles/settings.lua, and runs this file again to apply it live.

local defaults = {
    animations       = false, -- false = everything instant
    direct_scanout   = 2,     -- fullscreen apps skip the compositor: 0 off, 1 all, 2 games only
    color_management = false, -- only does useful work on HDR / wide-gamut monitors
    bar_cpu          = true,  -- waybar metrics, read by bin/bar-metric (not by Hyprland)
    bar_memory       = true,
}

local s = {}
for k, v in pairs(defaults) do s[k] = v end

local ok, user = pcall(dofile, os.getenv("HOME") .. "/.config/dotfiles/settings.lua")
if ok and type(user) == "table" then
    for k, v in pairs(user) do
        if defaults[k] ~= nil and type(v) == type(defaults[k]) then s[k] = v end
    end
end

hl.config({
    animations = { enabled = s.animations },
    render = {
        direct_scanout = s.direct_scanout,
        cm_enabled     = s.color_management,
    },
})

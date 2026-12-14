-- Ink Dark: square, hairline, solid. Loaded after looknfeel.lua, so these win.
hl.config({
    general = {
        gaps_in     = 4,
        gaps_out    = 8,
        border_size = 1,
        col = {
            active_border   = "rgb(e3dccd)",
            inactive_border = "rgb(3a3833)",
        },
    },
    decoration = {
        rounding         = 0,
        active_opacity   = 1.0,
        inactive_opacity = 1.0,
        blur   = { enabled = false },
        shadow = { enabled = false },
    },
})

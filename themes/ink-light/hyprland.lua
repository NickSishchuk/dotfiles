-- Ink Light: square, hairline, no blur. Loaded after looknfeel.lua, so these win.
hl.config({
    general = {
        gaps_in     = 4,
        gaps_out    = 8,
        border_size = 1,
        col = {
            active_border   = "rgb(141413)",
            inactive_border = "rgb(c9c1b1)",
        },
    },
    decoration = {
        rounding = 0,
        blur     = { enabled = false },
    },
})

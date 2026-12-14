-- Ink Soft Dark: square, hairline, no blur. Loaded after looknfeel.lua, so these win.
hl.config({
    general = {
        gaps_in     = 4,
        gaps_out    = 8,
        border_size = 1,
        col = {
            active_border   = "rgb(cbc2b0)",
            inactive_border = "rgb(46433e)",
        },
    },
    decoration = {
        rounding = 0,
        blur     = { enabled = false },
    },
})

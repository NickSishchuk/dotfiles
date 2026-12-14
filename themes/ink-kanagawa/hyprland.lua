-- Ink Kanagawa (Dragon): square, hairline, no blur. Loaded after looknfeel.lua, so these win.
hl.config({
    general = {
        gaps_in     = 4,
        gaps_out    = 8,
        border_size = 1,
        col = {
            active_border   = "rgb(c5c9c5)",
            inactive_border = "rgb(625e5a)",
        },
    },
    decoration = {
        rounding = 0,
        blur     = { enabled = false },
    },
})

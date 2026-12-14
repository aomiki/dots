hl.monitor({
    output = "eDP-1",
    mode = "2560x1600@60.00Hz",
    position = "0x0",
    scale = "auto",
    bitdepth = 8
})

-- light tv
--hl.monitor({ output = "HDMI-A-2", mode = "2560x1440@59.95Hz", position = "1600x0", scale = 1 })

-- home tv
--hl.monitor({ output = "HDMI-A-2", mode = "1920x1080@60.00Hz", position = "1600x0", scale = 1, bitdepth = 8 })

-- home setup
--hl.monitor({ output = "DP-5", mode = "2560x1440@165.00Hz", position = "1600x0", scale = 1, bitdepth = 10 })
hl.monitor({ output = "DP-1", mode = "2560x1440@165.00Hz", position = "1600x0", scale = 1, bitdepth = 10 })
hl.monitor({ output = "HDMI-A-2", mode = "1920x1080@74.97Hz", position = "4160x0", scale = 1, bitdepth = 8, cm = "srgb", transform = 1 })

hl.config({
    render = {
        cm_auto_hdr = 1,
        direct_scanout = 0
    },
    quirks = {
        prefer_hdr = false
    }
})

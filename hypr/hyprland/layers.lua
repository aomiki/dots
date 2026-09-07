-- bars
hl.layer_rule({
    match = { namespace = "waybar" },
    ignore_alpha = 0.18,
    blur = true
})

hl.layer_rule({
    match = { namespace = "quickshell" },
    blur = true
})

-- swaync
hl.layer_rule({
    match = { namespace = "swaync-control-center" },
    ignore_alpha = 0.5,
    blur = true
})

hl.layer_rule({
    match = { namespace = "swaync-notification-window" },
    ignore_alpha = 0.5,
    blur = true
})

-- fuzzel (app launcher)
hl.layer_rule({
    match = { namespace = "launcher" },
    ignore_alpha = 0.1,
    blur = true,
    dim_around = true,
    animation = "popin"
})

-- fuzzel (but for picking stuff)
hl.layer_rule({
    match = { namespace = "picker" },
    ignore_alpha = 0.1,
    blur = true,
    dim_around = true,
    animation = "slide"
})

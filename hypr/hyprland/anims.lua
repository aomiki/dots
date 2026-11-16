-- springs: stiffness = speed, damping = less bounce, ζ = c / (2·√k)
hl.curve("snappy",    { type = "spring", mass = 1, stiffness = 280, damping = 28 }) -- ζ 0.84, ~0.3 s
hl.curve("soft",      { type = "spring", mass = 1, stiffness = 170, damping = 22 }) -- ζ 0.84, no visible bounce
hl.curve("workspace", { type = "spring", mass = 1, stiffness = 200, damping = 21 }) -- ζ 0.74, ~3% overshoot
-- beziers for fades and closing
hl.curve("easeOutQuint", { type = "bezier", points = { {0.23, 1},   {0.32, 1} } })
hl.curve("quickIn",      { type = "bezier", points = { {0.4, 0},    {1, 1}    } }) -- accelerate away

-- windows
hl.animation({ leaf = "windowsIn",   enabled = true, speed = 4,   spring = "soft",       style = "popin 87%" })
hl.animation({ leaf = "windowsOut",  enabled = true, speed = 2,   bezier = "quickIn",    style = "popin 90%" })
hl.animation({ leaf = "windowsMove", enabled = true, speed = 3,   spring = "snappy" })

-- fades
hl.animation({ leaf = "fadeIn",      enabled = true, speed = 3,   bezier = "easeOutQuint" })
hl.animation({ leaf = "fadeOut",     enabled = true, speed = 1.5, bezier = "quickIn" })
hl.animation({ leaf = "fadeSwitch",  enabled = true, speed = 3,   bezier = "easeOutQuint" })
hl.animation({ leaf = "fadeDim",     enabled = true, speed = 3,   bezier = "easeOutQuint" })
hl.animation({ leaf = "fadeLayers",  enabled = true, speed = 2,   bezier = "easeOutQuint" })
hl.animation({ leaf = "border",      enabled = true, speed = 3,   bezier = "easeOutQuint" })

-- layers (fuzzel, swaync, bar); your layer rules still pick the style per namespace
hl.animation({ leaf = "layersIn",    enabled = true, speed = 3,   spring = "soft",       style = "popin 90%" })
hl.animation({ leaf = "layersOut",   enabled = true, speed = 1.5, bezier = "quickIn",    style = "fade" })

-- workspaces
hl.animation({ leaf = "workspaces",       enabled = true, speed = 4, spring = "workspace", style = "slidefade 20%" })
hl.animation({ leaf = "specialWorkspace", enabled = true, speed = 4, spring = "soft",      style = "slidefadevert 15%" })
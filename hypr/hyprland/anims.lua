hl.curve( "rubber", { type = "spring", mass = 1, stiffness = 80, dampening = 10 } )
hl.curve( "overshoot", { type = "bezier", points = { {0.5, 0.9}, {0.1, 1.1} } } )

hl.animation({ leaf = "workspaces", enabled = true, speed = 80, spring = "rubber"})
hl.animation({ leaf = "windows", enabled = true, speed = 7, bezier = "default", style = "slide top" })

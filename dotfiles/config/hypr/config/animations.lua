local function animation_bezier(leaf, enabled, speed, bezier, style)
	hl.animation({ leaf = leaf, enabled = enabled, speed = speed, bezier = bezier, style = style })
end

local function animation_spring(leaf, enabled, speed, spring, style)
	hl.animation({ leaf = leaf, enabled = enabled, speed = speed, spring = spring, style = style })
end

hl.config({
	animations = {
		enabled = true,
		workspace_wraparound = true,
	},
})

-- Curves
hl.curve("easeInOutSine", {
	type = "bezier",
	points = {
		{ 0.37, 0 },
		{ 0.63, 1 },
	},
})

hl.curve("easeOutQuint", {
	type = "bezier",
	points = {
		{ 0.23, 1 },
		{ 0.32, 1 },
	},
})

hl.curve("spring", {
	type = "spring",
	mass = 2,
	stiffness = 100,
	dampening = 15,
})

-- animation_beziers
animation_bezier("windows", true, 4, "easeOutQuint", "")
animation_bezier("windowsIn", true, 4, "easeOutQuint", "slide up")
animation_bezier("windowsOut", true, 4, "easeOutQuint", "gnomed")
animation_bezier("windowsMove", true, 4, "easeOutQuint", "")
animation_bezier("workspaces", true, 2.5, "easeInOutSine", "slidefadevert")
animation_bezier("specialWorkspace", true, 3, "easeInOutSine", "slide bottom")
animation_bezier("layers", true, 1.81, "easeInOutSine", "")
animation_bezier("layersIn", true, 3, "easeOutQuint", "popin 80%")
animation_bezier("layersOut", true, 3, "easeOutQuint", "popin 80%")

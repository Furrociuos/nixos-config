require("config.global")

-- Workspace Rules
hl.workspace_rule({
	workspace = "special:stash",
	gaps_out = 100,
	gaps_in = 50,
})

hl.workspace_rule({
	workspace = "special:spotify",
	gaps_out = 100,
	layout = "monocle",
})

hl.workspace_rule({
	workspace = "special:steam",
	layout = "monocle",
	gaps_out = 0,
	on_created_empty = "steam",
})

hl.workspace_rule({
	workspace = "special:download",
	layout = "scrolling",
	gaps_out = 100,
	gaps_in = 100,
	on_created_empty = "uget-gtk",
})

hl.workspace_rule({
	workspace = "special:discord",
	layout = "monocle",
	gaps_out = 50,
	on_created_empty = Discord,
})

hl.workspace_rule({
	workspace = "special:launcher",
	layout = "monocle",
	gaps_out = 50,
	on_created_empty = "flatpak run com.grantshipley.Klay.Devel",
})

-- Workspace Window Rules
hl.window_rule({
	name = "special (stash)",
	match = { workspace = "special:stash" },
	scrolling_width = 1.0,
	stay_focused = true,
})

hl.window_rule({
	name = "special (download)",
	match = { workspace = "special:download" },
	scrolling_width = 1.0,
})

-- Workspace Functions

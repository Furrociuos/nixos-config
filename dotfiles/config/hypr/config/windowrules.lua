local function rule(rules)
	hl.window_rule(rules)
end

rule({ match = { class = "Spotify" }, focus_on_activate = false, workspace = "special:spotify silent" })
rule({ match = { class = "term.float" }, float = true, stay_focused = true })
rule({ match = { class = "vesktop" }, focus_on_activate = true, monitor = "eDP-1" })
rule({ match = { xwayland = true }, no_blur = true })
rule({ match = { float = true }, animation = "popin 80%" })
rule({ match = { class = "org.kde.kdeconnect.daemon" }, float = true })
rule({
	match = { class = "com.github.persepolisdm.persepolis" },
	workspace = "special:download",
	focus_on_activate = true,
})
rule({ match = { title = "Authentication Required" }, float = true })

rule({
	name = "suppress-maximize-events",
	match = { class = ".*" },

	suppress_event = "maximize",
})

rule({
	name = "fix-xwayland-drags",
	match = {
		class = "^$",
		title = "^$",
		xwayland = true,
		float = true,
		fullscreen = false,
		pin = false,
	},

	no_focus = true,
})

rule({
	name = "davinky-splash",
	match = {
		class = "resolve",
		title = "resolve",
	},
	border_size = 0,
	no_blur = true,
})

rule({
	name = "kdenlive",
	match = {
		class = "org.kde.kdenlive",
		title = "Kdenlive",
	},
	float = true,
})

rule({
	name = "rule (games)",
	match = {
		class = "^(gamescope)$",
	},
	tag = "+game",
})

rule({
	name = "tag (game)",
	match = { tag = "game" },
	workspace = "emptynm",
	monitor = "HDMI-A-2",
	fullscreen = true,
	content = "game",
	immediate = true,
	idle_inhibit = "focus",
})

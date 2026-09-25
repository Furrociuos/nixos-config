local function rule(rules)
	hl.window_rule(rules)
end

rule({ match = { class = "Spotify" }, focus_on_activate = false, workspace = "special:spotify silent" })
rule({ match = { class = "term.float" }, float = true, stay_focused = true })
rule({ match = { class = "discord" }, focus_on_activate = true, monitor = "eDP-1" })
rule({ match = { class = "io.github.tsouth89.Omakade" }, workspace = "special:launcher", suppress_event = "fullscreen" })
rule({ match = { xwayland = true }, no_blur = true })
rule({ match = { float = true }, animation = "popin 80%" })
rule({ match = { class = "org.kde.kdeconnect.daemon" }, float = true })
rule({ match = { class = "Uget-gtk" }, workspace = "special:download", focus_on_activate = true })
rule({ match = { title = "Authentication Required" }, float = true })

rule({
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
	name = "proton wayland",
	match = { xdg_tag = "proton-game" },
	tag = "+game",
})

rule({
	name = "launcher",
	match = { class = "^(com.grantshipley.Klay.Devel)$" },
	workspace = "special:launcher",
	fullscreen = false,
	tile = true,
	suppress_event = "fullscreen",
})

rule({
	name = "minecraft",
	match = { class = "^(.*Minecraft.*|RLCraft)$" },
	fullscreen = true,
	tag = "+minecraft",
})

rule({
  name = "launchers",
  match = { class = "^(steam)$"},
  tag = "+launcher",
})

rule({
	name = "tag (game)",
	match = { tag = "^(game|minecraft)$" },

	monitor = "HDMI-A-2",

	sync_fullscreen = true,
	content = "game",
	immediate = true,
	allows_input = true,
  focus_on_activate = true,
})

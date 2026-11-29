local function rule(rules)
	hl.window_rule(rules)
end

rule({ match = { class = "Spotify" }, focus_on_activate = false, workspace = "special:spotify silent" })
rule({ match = { class = "term.float" }, float = true, stay_focused = true })
rule({ match = { class = "vesktop" }, focus_on_activate = true, monitor = "eDP-1" })
rule({ match = { title = "GoofCord Screenshare", class = "goofcord" }, float = true })
rule({ match = { xwayland = true }, no_blur = true })
rule({ match = { float = true }, animation = "popin 80%" })
rule({ match = { class = "org.kde.kdeconnect.daemon" }, float = true })
rule({ match = { class = "Motrix" }, workspace = "special:download silent" })
rule({ match = { title = "Authentication Required" }, float = true })
rule({ match = { class = "hyprland-share-picker" }, float = true})
rule({ match = { title = "Open.*", class = "dev.duxlabs.files" }, float = true})
rule({ match = { class = "steam", title = "^notificationtoasts_.+_desktop" }, rounding = 0 })
rule({ match = { class = "steam", title = "Launching..." }, workspace = "special:idk silent" })
rule({ match = { title = "Welcome.*", class = "jetbrains-studio" }, float = true})
rule({ match = { class = "app.heronite.Heronite" }, workspace = "name:console", focus_on_activate = true })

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
  name = "dolphin",
  match = {
    class = "org.kde.dolphin",
    title = "^(Copying.*|Moving.*|Deleting.*|Creating.*)$"
  },

  float = true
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
  tile = true,
})

rule({
	name = "minecraft",
	match = { class = "^(.*Minecraft.*|RLCraft)$" },
	fullscreen = true,
	tag = "+minecraft",
})

rule({
	name = "tag (game)",
	match = { tag = "^(game|minecraft)$" },

	monitor = "HDMI-A-2",

  workspace = "name:console",
	sync_fullscreen = true,
	content = "game",
	immediate = true,
	allows_input = true,
  focus_on_activate = true,
})

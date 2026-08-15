require("config.colors")

hl.config({
	general = {
		gaps_in = 10,
		gaps_out = 15,

		border_size = 2,

		col = {
			--			active_border = primary,
			--			inactive_border = outline,
		},

		resize_on_border = true,
		allow_tearing = false,

		layout = "scrolling",
		modal_parent_blocking = true,

		snap = {
			enabled = true,
		},
	},
	render = {
		direct_scanout = 0,
	},

	misc = {
		disable_hyprland_logo = true,
		disable_splash_rendering = true,
		force_default_wallpaper = 0,
		--		background_color = surface,
		focus_on_activate = false,
		initial_workspace_tracking = 0,
		middle_click_paste = false,
		vrr = 0,
	},
})

hl.config({
	decoration = {
		rounding = 20,
		rounding_power = 2,

		blur = {
			enabled = true,
			size = 2,
			passes = 3,
		},

		shadow = {
			enabled = true,
			range = 4,
			render_power = 3,
			color = 0xee1a1a1a,
		},

		wobble = {
			enabled = false,
		},
	},
})

hl.layer_rule({
	name = "grimblast",
	match = { namespace = "hyprpicker||selection" },
	animation = "fade",
})

hl.layer_rule({
	name = "noctalia",
	match = {
		namespace = "^noctalia-(bar-.+|notification|dock|panel|attached-panel|osd|window-switcher)$",
	},
	no_anim = true,
	ignore_alpha = 0.5,
	blur = true,
	blur_popups = true,
})

hl.layer_rule({
	match = { namespace = "dms:.*" },
	no_anim = true,
})

hl.layer_rule({
	match = { namespace = "dms:(color-picker|clipboard|spotlight|settings|power-menu)" },
	blur = true,
	ignore_alpha = 0,
})

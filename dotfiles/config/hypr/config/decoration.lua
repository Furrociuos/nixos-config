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
			enabled = false,
		},
	},
})

hl.layer_rule({
	name = "rofi",
	match = { namespace = "rofi" },
	blur = true,
	animation = "popin 80%",
})

hl.layer_rule({
	name = "mako",
	match = { namespace = "notifications" },
	blur = true,
	ignore_alpha = 0,
	animation = "slide",
})

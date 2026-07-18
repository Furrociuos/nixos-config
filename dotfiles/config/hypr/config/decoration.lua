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
	name = "swaync",
	match = { namespace = "swaync-notification-window||swaync-control-center" },
	blur = true,
	ignore_alpha = 0,
	animation = "slide top",
})

hl.layer_rule({
	name = "bar-panels",
	match = { namespace = "shell:controlcenterbar||shell:battery" },
	animation = "slide top",
})

hl.layer_rule({
	name = "bottom",
	match = { namespace = "shell:gamepanel" },
	animation = "slide bottom",
})

hl.layer_rule({
	name = "shell-osd",
	match = { namespace = "shell:osd" },
	animation = "fade",
})

hl.layer_rule({
	name = "grimblast",
	match = { namespace = "hyprpicker||selection" },
	animation = "fade",
})

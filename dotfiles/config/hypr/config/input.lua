hl.config({
	input = {
		kb_layout = "us",
		kb_variant = "",
		kb_model = "",
		kb_options = "",
		kb_rules = "",

		follow_mouse = 1,

		sensitivity = 0,
		accel_profile = "flat",

		touchpad = {
			disable_while_typing = true,
			natural_scroll = true,
		},
	},
})

hl.device({
	name = "elan0524:00-04f3:3215-touchpad",
	sensitivity = 0.5,
	accel_profile = "adaptive",
})

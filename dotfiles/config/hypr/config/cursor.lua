hl.env("HYPRCURSOR_SIZE", "24")
hl.env("XCURSOR_SIZE", "24")

hl.config({
	cursor = {
		sync_gsettings_theme = true,
		inactive_timeout = 5,
		no_hardware_cursors = 1,
		use_cpu_buffer = 2,
	},
})

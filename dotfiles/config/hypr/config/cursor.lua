hl.env("HYPRCURSOR_THEME", "capitaine-cursors")
hl.env("XCURSOR_THEME", "capitaine-cursors")
hl.env("HYPRCURSOR_SIZE", "32")
hl.env("XCURSOR_SIZE", "32")

hl.config({
	cursor = {
		sync_gsettings_theme = true,
		inactive_timeout = 5,
		no_hardware_cursors = 2,
		use_cpu_buffer = 2,
	},
})

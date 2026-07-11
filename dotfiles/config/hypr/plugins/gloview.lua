require("config.global")
if hl.plugin.gloview then
	hl.config({
		plugin = {
			gloview = {
				layout = "natural",
				anchor = "left",
				passthrough_keys = 0,
				key_close = "super",
			},
		},
	})

	Bind({ Mod, "Super_L" }, hl.plugin.gloview.toggle)
end

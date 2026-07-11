require("config.global")
if hl.plugin.scrolloverview then
	hl.config({
		plugin = {
			scrolloverview = {
				gesture_distance = 300, -- how far is the "max" for the gesture
				scale = 0.5, -- preferred overview scale
				workspace_gap = 50,
				layout = "vertical", -- vertical or horizontal
				blur = true, -- blur only the main overview wallpaper

				shadow = {
					enabled = true,
					range = 50,
					render_power = 3,
					color = 0xee1a1a1a,
				},
			},
		},
	})

	Bind({ Mod, "Super_L" }, function()
		hl.plugin.scrolloverview.overview("toggle")
	end)

	hl.plugin.scrolloverview.gesture({ fingers = 4, direction = "vertical", disable_inhibit = true })
end

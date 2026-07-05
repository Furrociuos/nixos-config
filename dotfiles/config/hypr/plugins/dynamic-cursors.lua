if hl.plugin.dynamic_cursors then
	hl.config({
		plugin = {
			dynamic_cursors = {
				mode = "tilt",
				threshold = 2,

				shake = {
					threshold = 20.0,
					effects = true,
				},

				hyprcursor = {
					nearest = true,
				},
			},
		},
	})
end

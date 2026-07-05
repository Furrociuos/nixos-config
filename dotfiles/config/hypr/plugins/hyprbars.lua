require("config.global")
if hl.plugin.hyprbars then
	local function rule(rules)
		hl.window_rule(rules)
	end

	hl.config({
		plugin = {
			hyprbars = {
				bar_color = surface,
				bar_text_font = Font,
				bar_text_size = 14,
				bar_height = 30,
				bar_text_align = "left",
				bar_padding = 20,
				bar_precedence_over_border = true,
				bar_part_of_window = true,

				inactive_button_color = outline,
			},
		},
	})

	hl.plugin.hyprbars.add_button({
		bg_color = error,
		fg_color = surface,
		size = 20,
		icon = "",
		action = "hyprctl dispatch 'hl.dsp.window.close()'",
	})

	hl.plugin.hyprbars.add_button({
		bg_color = primary,
		fg_color = surface,
		size = 20,
		icon = "",
		action = "hyprctl dispatch 'hl.dsp.window.float({ 'toggle' })'",
	})

	rule({ match = { float = false }, ["hyprbars:no_bar"] = true })
	rule({ match = { class = "resolve", title = "resolve" }, ["hyprbars:no_bar"] = true })
	rule({ match = { class = "org.kde.kdenlive", title = "Kdenlive" }, ["hyprbars:no_bar"] = true })
end

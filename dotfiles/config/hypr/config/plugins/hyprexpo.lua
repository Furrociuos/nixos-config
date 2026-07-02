require("config.colors")
require("config.global")

local smw = hl.plugin.split_monitor_workspaces

Bind({ Mod, "Tab" }, function()
	hl.plugin.hyprexpo.expo("toggle")
end)

hl.define_submap("hyprexpo", function()
	hl.bind("h", function()
		hl.plugin.hyprexpo.kb_focus("left")
	end)
	hl.bind("l", function()
		hl.plugin.hyprexpo.kb_focus("right")
	end)
	hl.bind("k", function()
		hl.plugin.hyprexpo.kb_focus("up")
	end)
	hl.bind("j", function()
		hl.plugin.hyprexpo.kb_focus("down")
	end)
	hl.bind("return", function()
		hl.plugin.hyprexpo.kb_confirm()
	end)
	hl.bind("space", function()
		hl.plugin.hyprexpo.kb_confirm()
	end)
	hl.bind("escape", function()
		hl.plugin.hyprexpo.expo("cancel")
	end)

	for i = 1, 9 do
		local key = tostring(i)
		hl.bind(key, function()
			return smw.workspace(i)
		end)
	end
end)

hl.config({
	plugin = {
		hyprexpo = {
			columns = 3,
			gaps_in = 10,
			gaps_out = 15,
			bg_col = surface,
			workspace_method = "first",
			skip_empty = true,
			gesture_distance = 200,
			cancel_key = "off",
			show_cursor = 1,
			label_enable = false,

			border_color_current = primary,
			border_color_focus = primary,
			border_color_hover = outline,
			drag_drop_proxy_color = outline,
			drag_drop_proxy_active_color = primary,
		},
	},
})

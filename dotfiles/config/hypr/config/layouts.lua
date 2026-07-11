require("config.global")

local function bind(keys, action, opts)
	hl.bind(table.concat(keys, "+"), action, opts)
end

local function switchMap()
	local layout = hl.get_active_workspace().tiled_layout
	if layout == "scrolling" then
		hl.dispatch(hl.dsp.submap("Scrolling"))
	elseif layout == "dwindle" then
		hl.dispatch(hl.dsp.submap("Dwindle"))
	elseif layout == "monocle" then
		hl.dispatch(hl.dsp.submap("Monocle"))
	end
end

hl.on("workspace.active", function()
	switchMap()
end)

hl.on("hyprland.start", function()
	switchMap()
end)

hl.on("config.reloaded", function()
	switchMap()
end)

hl.on("keybinds.submap", function(map)
	if map ~= "hyprexpo" then
		switchMap()
	end
end)

hl.config({
	scrolling = {
		fullscreen_on_one_column = true,
		focus_fit_method = 1,
		column_width = 0.667,
		wrap_focus = false,
		wrap_swapcol = false,
		follow_min_visible = 1.0,
	},
})

hl.define_submap("Scrolling", function()
	bind({ Mod, "R" }, hl.dsp.layout("colresize +conf"))
	bind({ Mod, "SHIFT", "R" }, hl.dsp.layout("colresize -conf"))
	bind({ Mod, "CONTROL", "L" }, hl.dsp.layout("swapcol r"))
	bind({ Mod, "CONTROL", "H" }, hl.dsp.layout("swapcol l"))
	bind({ Mod, "Slash" }, hl.dsp.layout("promote"))

	Bind({ Mod, "SHIFT", "mouse_down" }, hl.dsp.layout("focus l"))
	Bind({ Mod, "SHIFT", "mouse_up" }, hl.dsp.layout("focus r"))

	bind({ Mod, "L" }, hl.dsp.layout("focus r"))
	bind({ Mod, "K" }, hl.dsp.layout("focus u"))
	bind({ Mod, "J" }, hl.dsp.layout("focus d"))
	bind({ Mod, "H" }, hl.dsp.layout("focus l"))
end)

hl.define_submap("Dwindle", function()
	bind({ Mod, "ALT", "P" }, hl.dsp.window.pseudo("active"))

	bind({ Mod, "L" }, hl.dsp.focus({ direction = "right" }))
	bind({ Mod, "K" }, hl.dsp.focus({ direction = "up" }))
	bind({ Mod, "J" }, hl.dsp.focus({ direction = "down" }))
	bind({ Mod, "H" }, hl.dsp.focus({ direction = "left" }))
end)

hl.define_submap("Monocle", function()
	bind({ Mod, "H" }, hl.dsp.layout("cycleprev"))
	bind({ Mod, "L" }, hl.dsp.layout("cyclenext"))
end)

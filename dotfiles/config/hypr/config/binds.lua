require("config.global")
require("config.colors")

hl.config({
	binds = {
		hide_special_on_workspace_change = true,
		movefocus_cycles_fullscreen = true,
		movefocus_cycles_groupfirst = true,
		scroll_event_delay = true,
	},
	gestures = {
		workspace_swipe_forever = false,
	},
})

-- Gestures
hl.gesture({
	fingers = 3,
	direction = "up",
	action = function()
		hl.dispatch(hl.dsp.focus({ workspace = "m+1" }))
	end,
})

hl.gesture({
	fingers = 3,
	direction = "down",
	action = function()
		hl.dispatch(hl.dsp.focus({ workspace = "m-1" }))
	end,
})

hl.gesture({ fingers = 3, direction = "horizontal", action = "scroll_move" })

-- App Shortcuts
Bind({ Mod, "Return" }, hl.dsp.exec_cmd(Terminal))
Bind({ Mod, "E" }, hl.dsp.exec_cmd(FileManager))
Bind({ Mod, "B" }, hl.dsp.exec_cmd(Browser))
Bind({ Mod, "C" }, hl.dsp.exec_cmd(Discord))
--Bind({ Mod, "Space" }, hl.dsp.exec_cmd("vicinae toggle"))

-- Shell
--Bind({ Mod, "SHIFT", "P" }, hl.dsp.exec_cmd("qs ipc call powermenu toggle"))
--Bind({ Mod, "V" }, hl.dsp.exec_cmd("qs ipc call clipboard toggle"))

Bind({ Mod, "V" }, hl.dsp.exec_cmd("dms ipc call clipboard toggle"))
Bind({ Mod, "Space" }, hl.dsp.exec_cmd("dms ipc call spotlight toggle"))
Bind({ Mod, "SHIFT", "P" }, hl.dsp.exec_cmd("dms ipc call powermenu toggle"))
Bind({ Mod, "Q" }, hl.dsp.exec_cmd("qs ipc call controlcenter toggle"))
--Bind({ Mod, "Grave" }, hl.dsp.exec_cmd("qs ipc call gamemode toggle"))

-- Window
Bind({ Mod, "W" }, function()
	Close()
end)
Bind({ Mod, "F" }, hl.dsp.window.float({ "toggle" }))
Bind({ Mod, "SHIFT", "F" }, hl.dsp.window.fullscreen({ "fullscreen", "toggle" }))

Bind({ Mod, "mouse:272" }, hl.dsp.window.drag(), { mouse = true })
Bind({ Mod, "mouse:273" }, hl.dsp.window.resize(), { mouse = true })
Bind({ Mod, "Control_L" }, hl.dsp.window.resize(), { mouse = true })

Bind({ Mod, "SHIFT", "H" }, hl.dsp.window.move({ direction = "left" }))
Bind({ Mod, "SHIFT", "J" }, hl.dsp.window.move({ direction = "down" }))
Bind({ Mod, "SHIFT", "K" }, hl.dsp.window.move({ direction = "up" }))
Bind({ Mod, "SHIFT", "L" }, hl.dsp.window.move({ direction = "right" }))

-- Workspace
Bind({ Mod, "u" }, hl.dsp.focus({ workspace = "m+1" }))
Bind({ Mod, "i" }, hl.dsp.focus({ workspace = "m-1" }))

Bind({ Mod, "SHIFT", "u" }, hl.dsp.window.move({ workspace = "m+1" }))
Bind({ Mod, "SHIFT", "i" }, hl.dsp.window.move({ workspace = "m-1" }))

Bind({ Mod, "mouse_up" }, hl.dsp.focus({ workspace = "m-1" }))
Bind({ Mod, "mouse_down" }, hl.dsp.focus({ workspace = "m+1" }))

-- Special Workspace
Bind({ Mod, "S" }, hl.dsp.workspace.toggle_special("stash"))
Bind({ Mod, "SHIFT", "S" }, function()
	local w = hl.get_active_window()
	if w ~= nil and w.workspace.name == "special:stash" then
		hl.notification.create({ text = "Window Unstashed", timeout = 2000, icon = 1, color = primary })
		hl.dispatch(hl.dsp.window.move({ workspace = "+0" }))
	else
		hl.notification.create({ text = "Window Stashed", timeout = 2000, icon = 1, color = primary })
		hl.dispatch(hl.dsp.window.move({ workspace = "special:stash" }))
	end
end)

Bind({ Mod, "ALT", "C" }, hl.dsp.workspace.toggle_special("discord"))
Bind({ Mod, "SHIFT", "C" }, function()
	local w = hl.get_active_window()
	if w ~= nil and w.workspace.name == "special:discord" and w.class == "discord" then
		hl.notification.create({ text = "Window Unstashed", timeout = 2000, icon = 1, color = primary })
		hl.dispatch(hl.dsp.window.move({ workspace = "+0" }))
	else
		if w ~= nil and w.class == "discord" then
			hl.notification.create({ text = "Window Stashed", timeout = 2000, icon = 1, color = primary })
			hl.dispatch(hl.dsp.window.move({ workspace = "special:discord" }))
		end
	end
end)

Bind({ Mod, "Z" }, hl.dsp.workspace.toggle_special("spotify"))

Bind({ Mod, "X" }, hl.dsp.workspace.toggle_special("gamescope"))

Bind({ Mod, "D" }, hl.dsp.workspace.toggle_special("download"))

Bind({ Mod, "Grave" }, hl.dsp.workspace.toggle_special("launcher"))

-- Screenshot
Bind({ "Print" }, hl.dsp.exec_cmd("grimblast copysave area -n -f"))
Bind({ Mod, "Print" }, hl.dsp.exec_cmd("grimblast copysave active -n -f"))
Bind({ "CONTROL", "Print" }, hl.dsp.exec_cmd("grimblast copysave output -n -f"))
Bind({ "ALT", "Print" }, hl.dsp.exec_cmd("grimblast copysave screen -n -f"))

-- Media
Bind({ Mod, "P" }, hl.dsp.exec_cmd("playerctl play-pause"))
Bind({ Mod, "SHIFT", "Comma" }, hl.dsp.exec_cmd("playerctl previous"))
Bind({ Mod, "SHIFT", "Period" }, hl.dsp.exec_cmd("playerctl next"))

-- Monitor
Bind({ "ALT", "Tab" }, hl.dsp.focus({ monitor = "+1" }))
Bind({ "ALT", "SHIFT", "Tab" }, hl.dsp.window.move({ monitor = "+1" }))

-- Volume
--Bind({ Mod, "F3" }, hl.dsp.exec_cmd("qs ipc call volume increment 5"), { repeating = true, locked = true })
--Bind({ Mod, "F2" }, hl.dsp.exec_cmd("qs ipc call volume decrement 5"), { repeating = true, locked = true })
--Bind({ Mod, "F1" }, hl.dsp.exec_cmd("qs ipc call volume mute output"))
--Bind({ Mod, "F4" }, hl.dsp.exec_cmd("qs ipc call volume mute input"))

Bind({ Mod, "F3" }, hl.dsp.exec_cmd("dms ipc call audio increment 5"), { repeating = true, locked = true })
Bind({ Mod, "F2" }, hl.dsp.exec_cmd("dms ipc call audio decrement 5"), { repeating = true, locked = true })
Bind({ Mod, "F1" }, hl.dsp.exec_cmd("dms ipc call audio mute"))
Bind({ Mod, "F4" }, hl.dsp.exec_cmd("dms ipc call mic mute"))

-- Brightness
Bind({ Mod, "F6" }, hl.dsp.exec_cmd("dms ipc call brightness increment 5 ''"), { repeating = true, locked = true })
Bind({ Mod, "F5" }, hl.dsp.exec_cmd("dms ipc call brightness decrement 5 ''"), { repeating = true, locked = true })

-- Misc
Bind({ Mod, "ALT", "R" }, function()
	hl.notification.create({ text = "Config Reloaded", timeout = 1500, icon = 1, color = error })
	hl.dispatch(hl.dsp.exec_cmd("hyprctl reload"))
end)

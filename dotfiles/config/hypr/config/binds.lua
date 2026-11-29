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
hl.gesture({ fingers = 3, direction = "vertical", action = "workspace" })
hl.gesture({ fingers = 3, direction = "horizontal", action = "scroll_move" })

-- App Shortcuts
bind({ Mod, "Return" }, hl.dsp.exec_cmd(Terminal))
bind({ Mod, "E" }, hl.dsp.exec_cmd(FileManager))
bind({ Mod, "B" }, hl.dsp.exec_cmd(Browser))
bind({ Mod, "C" }, hl.dsp.exec_cmd(Discord))
bind({ Mod, "Grave" }, hl.dsp.exec_cmd("~/AppImages/heronite.appimage"))

-- Shell
bind({ Mod, "V" }, hl.dsp.exec_cmd("dms ipc call clipboard toggle"))
bind({ Mod, "Space" }, hl.dsp.exec_cmd("dms ipc call spotlight-bar toggle"))
bind({ Mod, "SHIFT", "P" }, hl.dsp.exec_cmd("dms ipc call powermenu toggle"))

-- Dmenu
bind({ Mod, "Q" }, hl.dsp.exec_cmd("~/nixos-config/dotfiles/scripts/quickmenu.sh"))

-- Window
bind({ Mod, "W" }, hl.dsp.window.close())
bind({ Mod, "F" }, hl.dsp.window.float({ "toggle" }))
bind({ Mod, "SHIFT", "F" }, hl.dsp.window.fullscreen({ "fullscreen", "toggle" }))

bind({ Mod, "mouse:272" }, hl.dsp.window.drag(), { mouse = true })
bind({ Mod, "mouse:273" }, hl.dsp.window.resize(), { mouse = true })
bind({ Mod, "Control_L" }, hl.dsp.window.resize(), { mouse = true })

bind({ Mod, "Shift", "mouse_up"}, layout_bind({
  scrolling = hl.dsp.layout("focus l")
}))

bind({ Mod, "Shift", "mouse_down"}, layout_bind({
  scrolling = hl.dsp.layout("focus r")
}))

bind({ Mod, "R" }, layout_bind({
  scrolling = hl.dsp.layout("colresize +conf")
}))

bind({ Mod, "Shift", "R" }, layout_bind({
  scrolling = hl.dsp.layout("colresize -conf")
}))

bind({ Mod, "L" }, layout_bind({
  scrolling = hl.dsp.layout("focus r"),
  dwindle = hl.dsp.focus({ direction = "right" }),
  monocle = hl.dsp.layout("cyclenext")
}))

bind({ Mod, "H" }, layout_bind({
  scrolling = hl.dsp.layout("focus l"),
  dwindle = hl.dsp.focus({ direction = "left" }),
  monocle = hl.dsp.layout("cycleprev")
}))

bind({ Mod, "K" }, layout_bind({
  scrolling = focus_or_workspace("up", "m-1"),
  dwindle = focus_or_workspace("up", "m-1"),
  monocle = hl.dsp.focus({ workspace = "m-1" })
}))

bind({ Mod, "J" }, layout_bind({
  scrolling = focus_or_workspace("down", "m+1"),
  dwindle = focus_or_workspace("down", "m+1"),
  monocle = hl.dsp.focus({ workspace = "m+1" })
}))

bind({ Mod, "SHIFT", "H" }, hl.dsp.window.move({ direction = "left" }))
bind({ Mod, "SHIFT", "J" }, hl.dsp.window.move({ direction = "down" }))
bind({ Mod, "SHIFT", "K" }, hl.dsp.window.move({ direction = "up" }))
bind({ Mod, "SHIFT", "L" }, hl.dsp.window.move({ direction = "right" }))

-- Workspace
bind({ Mod, "mouse_up" }, hl.dsp.focus({ workspace = "m-1" }))
bind({ Mod, "mouse_down" }, hl.dsp.focus({ workspace = "m+1" }))

-- Special Workspace
bind({ Mod, "S" }, hl.dsp.workspace.toggle_special())
bind({ Mod, "SHIFT", "S" }, function()
	local w = hl.get_active_window()
	if w ~= nil and w.workspace.name == "special" then
		hl.notification.create({ text = "Window Unstashed", timeout = 2000, icon = 1, color = primary })
		hl.dispatch(hl.dsp.window.move({ workspace = "+0" }))
	else
		hl.notification.create({ text = "Window Stashed", timeout = 2000, icon = 1, color = primary })
		hl.dispatch(hl.dsp.window.move({ workspace = "special" }))
	end
end)

bind({ Mod, "ALT", "C" }, hl.dsp.workspace.toggle_special("discord"))
bind({ Mod, "SHIFT", "C" }, function()
	local w = hl.get_active_window()
	if w ~= nil and w.workspace.name == "special:discord" and w.class == "vesktop" then
		hl.notification.create({ text = "Window Unstashed", timeout = 2000, icon = 1, color = primary })
		hl.dispatch(hl.dsp.window.move({ workspace = "+0" }))
	else
		if w ~= nil and w.class == "vesktop" then
			hl.notification.create({ text = "Window Stashed", timeout = 2000, icon = 1, color = primary })
			hl.dispatch(hl.dsp.window.move({ workspace = "special:discord" }))
		end
	end
end)

bind({ Mod, "Z" }, hl.dsp.workspace.toggle_special("ferdium"))

bind({ Mod, "D" }, hl.dsp.workspace.toggle_special("download"))

-- Screenshot
bind({ "Print" }, hl.dsp.exec_cmd("hyprshot -m region -o " .. Screenshots))
bind({ Mod, "Print" }, hl.dsp.exec_cmd("hyprshot -m window -m active -o " .. Screenshots ), { device = { inclusive = false, list = { "2.4g-xbox-360-for-windows-keyboard" }}})
bind({ "CONTROL", "Print" }, hl.dsp.exec_cmd("hyprshot -m output -m active -o " .. Screenshots))

-- Media
bind({ Mod, "P" }, hl.dsp.exec_cmd("playerctl play-pause"))
bind({ Mod, "SHIFT", "Comma" }, hl.dsp.exec_cmd("playerctl previous"))
bind({ Mod, "SHIFT", "Period" }, hl.dsp.exec_cmd("playerctl next"))

-- Monitor
bind({ "ALT", "Tab" }, hl.dsp.focus({ monitor = "+1" }))
bind({ "ALT", "SHIFT", "Tab" }, hl.dsp.window.move({ monitor = "+1" }))

-- Volume
bind({ Mod, "F3" }, hl.dsp.exec_cmd("dms ipc call audio increment 5"), { repeating = true, locked = true })
bind({ Mod, "F2" }, hl.dsp.exec_cmd("dms ipc call audio decrement 5"), { repeating = true, locked = true })
bind({ Mod, "F1" }, hl.dsp.exec_cmd("dms ipc call audio mute"))
bind({ Mod, "F4" }, hl.dsp.exec_cmd("dms ipc call audio micmute"))

-- Brightness
bind({ Mod, "F6" }, hl.dsp.exec_cmd("dms ipc call brightness increment 1 ''"), { repeating = true, locked = true })
bind({ Mod, "F5" }, hl.dsp.exec_cmd("dms ipc call brightness decrement 1 ''"), { repeating = true, locked = true })

-- Misc
bind({ Mod, "ALT", "R" }, function()
	hl.notification.create({ text = "Config Reloaded", timeout = 1500, icon = 1, color = error })
	hl.dispatch(hl.dsp.exec_cmd("hyprctl reload"))
end)

-- Controller
bind({ "Super_R", "Print" }, hl.dsp.exec_cmd("GILRS_DISABLE_UDEV=1 ~/AppImages/heronite.appimage"), { long_press = true, inclusive = true, list = { "2.4g-xbox-360-for-windows-keyboard" } })
bind({ "Super_R", "Print" }, function ()
  if hl.get_active_workspace() ~= nil and hl.get_active_workspace().name == "console" then
    hl.exec_cmd("gamepad-osk --toggle")
  end
end,
{ inclusive = true, list = { "2.4g-xbox-360-for-windows-keyboard" } })

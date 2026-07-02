-- SOURCE FILES
require("config.global")

require("config.general")
require("config.env")
require("config.binds")
require("config.monitors")
require("config.decoration")
require("config.workspaces")
require("config.layouts")
require("config.animations")
require("config.windowrules")
require("config.input")
require("config.cursor")

require("plugins")
require("extensions")

-- AUTOSTART
hl.on("hyprland.start", function()
	hl.exec_cmd("qs")
	hl.exec_cmd("awww-daemon")
	hl.exec_cmd("/lib/mate-polkit/polkit-mate-authentication-agent-1")
	hl.exec_cmd("clipse -listen")

	hl.exec_cmd("dbus-update-activation-environment --systemd --all")
	hl.exec_cmd("systemctl --user start hyprland-session.target")

	hl.exec_cmd(Discord .. " --start-minimized")
	hl.exec_cmd("fdm --hidden")

	hl.exec_cmd("udiskie")
	hl.exec_cmd("nautilus --gapplication-service")

	hl.exec_cmd("hyprpm reload")
	hl.exec_cmd("wmname LG3D")
end)

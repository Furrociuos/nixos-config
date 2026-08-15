hl.on("hyprland.start", function()
	--	hl.exec_cmd("awww-daemon")
	--	hl.exec_cmd("/run/current-system/sw/bin/lxqt-policykit-agent")
	--  hl.exec_cmd("vicinae server")
	--	hl.exec_cmd("wl-paste --watch cliphist store")
	hl.exec_cmd("qs")

	hl.exec_cmd("sleep 1s && " .. Discord .. " --start-minimized")
	hl.exec_cmd("uget-gtk")
	hl.exec_cmd("steam -silent")

	hl.exec_cmd("udiskie")
	hl.exec_cmd("nautilus --gapplication-service")
end)

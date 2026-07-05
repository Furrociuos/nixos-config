hl.on("hyprland.start", function()
	hl.exec_cmd("qs")
	hl.exec_cmd("awww-daemon")
	hl.exec_cmd("/run/current-system/sw/bin/lxqt-policykit-agent")
	hl.exec_cmd("clipse -listen")

	hl.exec_cmd("dbus-update-activation-environment --systemd --all")
	hl.exec_cmd("systemctl start --user hypridle")

	hl.exec_cmd("sleep 1s && " .. Discord .. " --start-minimized")
	hl.exec_cmd("fdm --hidden")

	hl.exec_cmd("udiskie")
	hl.exec_cmd("nautilus --gapplication-service")

	hl.exec_cmd("wmname LG3D")
end)

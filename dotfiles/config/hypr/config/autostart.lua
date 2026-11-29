hl.on("hyprland.start", function()
  hl.exec_cmd("sleep 1s && systemctl --user restart wireplumber")
  hl.exec_cmd("systemctl --user start dms")
  hl.exec_cmd("kdeconnectd", { workspace = "special silent" })

	hl.exec_cmd("sleep 2s && " .. Discord .. " --start-minimized")
	hl.exec_cmd("motrix", { workspace = "special:download silent" })
  hl.exec_cmd("steam -silent")
  hl.exec_cmd("ferdium")

	hl.exec_cmd("udiskie")
end)

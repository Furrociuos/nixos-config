require("config.global")
package.path = package.path .. ";./?.lua;./?/init.lua"
local smw = require("plugins.split-monitor-workspaces")

local workspaces = 9

smw.setup({
	workspace_count = workspaces,
	monitor_priority = {  "HDMI-A-2", "eDP-1", "VIRTMON" },
	keep_focused = true,
	enable_persistent_workspaces = true,
})

for i = 1, smw.get_amount_of_workspaces() do
	local n = tostring(i)
	if n == "10" then
		n = "0"
	end -- Optional if you configured 10 workspaces: bind workspace 10 to SUPER + 0
	-- Switch to the Nth workspace on the currently focused monitor.
	Bind({ Mod, n }, smw.workspace(n))
	-- Move the active window to the Nth workspace on the currently focused monitor silently (no focus change).
	Bind({ Mod, "SHIFT", n }, smw.move_to_workspace(n))
end

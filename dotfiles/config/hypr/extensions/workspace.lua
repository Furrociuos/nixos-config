local num = 5
local ws = {}

local outputs = hl.get_monitors()

hl.on("monitor.added", function()
	hl.exec_cmd("hyprctl reload")
end)

for m, output in ipairs(outputs) do
	local m_name = output.name
	ws[m_name] = {}

	for i = 1, num do
		local ws_id = tostring(i + (m - 1) * num)
		hl.workspace_rule({
			workspace = ws_id,
			monitor = m_name,
			persistent = true,
		})

		table.insert(ws[m_name], ws_id)
	end
end

hl.on("monitor.removed", function(monitor)
	if monitor.name and hl.get_monitor(monitor.name).is_mirror == false then
		for _, ws_id in ipairs(ws[monitor.name]) do
			hl.workspace_rule({
				workspace = ws_id,
				monitor = "",
				persistent = false,
			})
		end
		ws[monitor.name] = nil
	end
end)

for i = 1, num do
	local key = i % (num + 1)
	Bind({ Mod, key }, function()
		local active = hl.get_active_monitor().name
		local target_ws = ws[active][i]

		if target_ws then
			hl.dispatch(hl.dsp.focus({ workspace = target_ws }))
		end
	end, { submap_universal = true })

	Bind({ Mod, "SHIFT", key }, function()
		local active = hl.get_active_monitor().name
		local target_ws = ws[active][i]

		if target_ws then
			hl.dispatch(hl.dsp.window.move({ workspace = target_ws }))
		end
	end)
end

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

Bind({ Mod, "I" }, hl.dsp.focus({ workspace = "m-1" }))
Bind({ Mod, "U" }, hl.dsp.focus({ workspace = "m+1" }))
Bind({ Mod, "SHIFT", "I" }, hl.dsp.window.move({ workspace = "m-1" }))
Bind({ Mod, "SHIFT", "U" }, hl.dsp.window.move({ workspace = "m+1" }))

Bind({ Mod, "mouse_down" }, hl.dsp.focus({ workspace = "m-1" }))
Bind({ Mod, "mouse_up" }, hl.dsp.focus({ workspace = "m+1" }))

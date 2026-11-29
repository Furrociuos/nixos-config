require("config.global")

-- Workspace Rules

hl.workspace_rule({
  workspace = "name:console",
  monitor = "HDMI-A-2",
  gaps_out = 0,
  gaps_in = 0,
})

hl.workspace_rule({
	workspace = "special",
	gaps_out = 100,
	gaps_in = 50,
})

hl.workspace_rule({
	workspace = "special:download",
	layout = "scrolling",
	gaps_out = 100,
	gaps_in = 100,
})

hl.workspace_rule({
	workspace = "special:discord",
	layout = "monocle",
	gaps_out = 50,
})

hl.workspace_rule({
  workspace = "special:ferdium",
  layout = "monocle",
  gaps_out = 50,
})

-- Scratchpads
local workspace_programs = {
    ["special:discord"]  = { "vesktop" },
    ["special:download"] = { "motrix" },
    ["special:ferdium"] = { "ferdium" },
}

hl.on("workspace.created", function(ws)

    local program = workspace_programs[ws.name]
    if program == nil then return end

    local cmd, rules = table.unpack(program)
    local rules2 = {}
    for k, v in pairs(rules or {}) do rules2[k] = v end
    rules2.workspace = ws.name .. " silent"

    hl.exec_cmd(cmd, rules2)
end)

-- Functions
hl.on("window.urgent", function(ws)
  if ws ~= nil and hl.get_window(ws).class == "app.heronite.Heronite" then
    hl.dispatch(hl.dsp.focus({ window = "class:app.heronite.Heronite" }))
  end
end)

hl.on("window.destroy", function()
  local ws = hl.get_active_workspace()
  if ws == nil then return end

  if tonumber(ws.name) == nil and ws.is_empty then
    hl.dispatch(hl.dsp.focus({ workspace = "m+1" }))
  end
end)

-- Workspace Window Rules
hl.window_rule({
	name = "special (download)",
	match = { workspace = "special:download" },
	scrolling_width = 1.0,
})

hl.window_rule({
  name = "gaming workspace",
  match = { workspace = "name:gaming" },
  scrolling_width = 1
})


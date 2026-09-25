require("config.global")

-- Workspace Rules
hl.workspace_rule({
	workspace = "special:stash",
	gaps_out = 100,
	gaps_in = 50,
})

hl.workspace_rule({
	workspace = "special:spotify",
	gaps_out = 100,
	layout = "monocle",
})

hl.workspace_rule({
	workspace = "special:steam",
	layout = "monocle",
	gaps_out = 0,
	on_created_empty = "steam",
})

hl.workspace_rule({
	workspace = "special:download",
	layout = "scrolling",
	gaps_out = 100,
	gaps_in = 100,
	on_created_empty = "uget-gtk",
})

hl.workspace_rule({
	workspace = "special:discord",
	layout = "monocle",
	gaps_out = 50,
	on_created_empty = Discord,
})

hl.workspace_rule({
	workspace = "special:launcher",
	layout = "monocle",
  decorate = false,
	on_created_empty = "omakade --couch",
})

hl.workspace_rule({
  workspace = "special:otter",
  layout = "monocle",
  gaps_out = 100,
  on_created_empty = "kitty otter-launcher"
})

-- Workspace Window Rules
hl.window_rule({
	name = "special (stash)",
	match = { workspace = "special:stash" },
	scrolling_width = 1.0,
	stay_focused = true,
})

hl.window_rule({
	name = "special (download)",
	match = { workspace = "special:download" },
	scrolling_width = 1.0,
})

-- Workspace Functions
hl.on("window.open", function(w)
  local a = hl.get_window(w)
  local ws = hl.get_active_special_workspace()
  if ws ~= nil and a ~= nil and ws.name == "special:launcher" and a.class ~= "io.github.tsouth89.Omakade" and a.tags[1] ~= "launcher*" then
    hl.dispatch(hl.dsp.window.move({ window = "class:" .. a.class, workspace = "+0" }))
    hl.dispatch(hl.dsp.window.tag({ tag = "+game", window = "class:" .. a.class }))
    hl.dispatch(hl.dsp.focus({ workspace = "+0" }))
  end
end)

hl.on("window.close", function(w)
  local a = hl.get_window(w)
  if a ~= nil and (a.tags[1] == "game" or a.tags[1] == "game*") then
    hl.timer(function()
      if hl.get_active_window() == nil or (hl.get_active_window() ~= nil and (hl.get_active_window().tags[1] ~= "game" or hl.get_active_window().tags[1] ~= "game*") and hl.get_active_window().floating ~= true) then
        hl.dispatch(hl.dsp.focus({ workspace = "special:launcher" }))
      end
    end, {timeout = 750, type = "oneshot" })
  end
end)

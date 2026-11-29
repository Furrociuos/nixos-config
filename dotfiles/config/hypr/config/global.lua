Terminal = "kitty"
FileManager = "dfiles ipc ui.open path=/home/furrociuos/ newWindow=true"
Browser = "zen-beta"
Discord = "vesktop"
Screenshots = "$HOME/Pictures/Screenshots"

Font = "JetBrainsMono Nerd Font"

Mod = "SUPER"

function bind(keys, action, opts)
	hl.bind(table.concat(keys, " + "), action, opts)
end

function focus_or_workspace(dir, ws)
    return function()
        local before = hl.get_active_window()

        if not before then
            hl.dispatch(hl.dsp.focus({ workspace = ws }))
            return
        end

        hl.dispatch(hl.dsp.focus({ direction = dir }))

        local after = hl.get_active_window()
        if not after or after.address == before.address then
            hl.dispatch(hl.dsp.focus({ workspace = ws }))
        end
    end
end

function layout_bind(bind_table)
    return function ()
        local workspace = hl.get_active_special_workspace() or
                          hl.get_active_workspace()

        if not workspace then
            return
        end

        local layout = workspace.tiled_layout

        if bind_table[layout] then
            hl.dispatch(bind_table[layout])
        end
    end
end

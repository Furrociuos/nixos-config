Terminal = "kitty"
FileManager = "nautilus -w"
Browser = "glide"
Discord = "discord"
GameLauncher = "pkill fuzzel || ~/dotfiles/bin/gaming.sh"
Screenshots = "$HOME/Pictures/Screenshots"

RofiThemes = "~/.config/rofi/themes/"

Font = "JetBrainsMono Nerd Font"

Mod = "SUPER"

function Close()
	local w = hl.get_active_window()
	if w ~= nil and w.class ~= "gamescope" then
		hl.dispatch(hl.dsp.window.close())
	end
end

function Bind(keys, action, opts)
	local o = { submap_universal = true }
	if opts ~= nil then
		for k, v in pairs(opts) do
			o[k] = v
		end
	end
	hl.bind(table.concat(keys, " + "), action, o)
end

function Sleep(n)
  os.execute("sleep " .. tonumber(n))
end

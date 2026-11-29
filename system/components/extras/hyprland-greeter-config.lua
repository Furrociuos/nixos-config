-- SYSC-Greet Hyprland Lua config for greetd greeter session

hl.monitor({
  output = "eDP-1",
  mode = "1920x1080",
  position = "0x0",
  scale = "1",
})

hl.monitor ({
  output = "HDMI-A-2",
  mode = "1920x1080",
  position = "auto",
  scale = "1",
  mirror = "eDP-1",
})


hl.config({
    animations = { enabled = false },
    decoration = {
        rounding = 0,
        blur = { enabled = false },
        shadow = { enabled = false },
    },
    general = { gaps_in = 0, gaps_out = 0, border_size = 0 },
    input = { kb_layout = "us", repeat_delay = 400, repeat_rate = 40 },
    misc = { disable_hyprland_logo = true },
	  cursor = {
      invisible = true
  	},
})

hl.window_rule({ match = { class = "kitty" }, rounding = 0 })

hl.on("hyprland.start", function()
    hl.exec_cmd("cd /var/lib/greeter && env HOME=/var/lib/greeter XDG_CACHE_HOME=/var/lib/greeter/.cache XDG_CONFIG_HOME=/var/lib/greeter/.config XDG_STATE_HOME=/var/lib/greeter/.local/state /run/current-system/sw/bin/sysc-greet --wallpaper-daemon")
    hl.exec_cmd("cd /var/lib/greeter && env HOME=/var/lib/greeter XDG_CACHE_HOME=/var/lib/greeter/.cache XDG_CONFIG_HOME=/var/lib/greeter/.config XDG_STATE_HOME=/var/lib/greeter/.local/state /run/current-system/sw/bin/kitty --start-as=fullscreen --config=/etc/greetd/kitty.conf /run/current-system/sw/bin/sysc-greet && /run/current-system/sw/bin/hyprctl dispatch 'hl.dsp.exit()'")
end)

-- SOURCE FILES
require("config.global")

require("config.general")
require("config.env")
require("config.binds")
require("config.monitors")
require("config.decoration")
require("config.workspaces")
require("config.layouts")
require("config.animations")
require("config.windowrules")
require("config.input")
require("config.cursor")
require("config.autostart")

pcall(require, "load")
require("plugins")

-- For Noctalia Color templates
require("noctalia").apply_theme()

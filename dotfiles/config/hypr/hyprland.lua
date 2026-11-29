-- SOURCE FILES
require("config.global")

require("config.general")
require("config.env")
require("config.binds")
require("config.decoration")
require("config.workspaces")
require("config.layouts")
require("config.animations")
require("config.windowrules")
require("config.input")
require("config.cursor")
require("config.autostart")
require("config.monitors")

pcall(require, "load")
require("plugins")

require("dms.colors")
--require("dms.outputs")

require("dms.cursor")
require("dms.layout")

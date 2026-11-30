--[[--
Updates the plugin from its GitHub releases (spfenwick/athenaeum), with
athenaeum/updatecore.lua.
--]]

local _ = require("gettext")

return require("athenaeum/updatecore").new{
    name = "athenaeum",
    title = _("Athenæum"),
    -- In settings/athenaeum/settings.lua, with the plugin's settings.
    settings_key = require("athenaeum/settings").UPDATES_KEY,
    settings = function() return require("athenaeum/settings").store() end,
    log_prefix = "Athenaeum:",
    repo = "spfenwick/athenaeum",
}

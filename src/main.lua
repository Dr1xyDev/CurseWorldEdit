-- Plugin by Dr1xyDev 

local config = import("config")
local state = import("state")
local interact = import("events/interact")
local block_break = import("events/block_break")
local register = import("commands/register")

local plugin = { version = config.VERSION }

function plugin.onEnable()
    interact.register()
    block_break.register()
    register.all()
    log.info("CurseWorldEdit v" .. plugin.version .. " enabled by Dr1xyDev")
    return true
end

function plugin.onDisable()
    state.reset()
    return true
end

return plugin

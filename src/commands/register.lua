local players = import("util/players")
local wands = import("tools/wands")
local dispatch = import("commands/dispatch")
local toolcmds = import("commands/tools")
local onCweCommand = import("commands/cwe")

local register = {}

function register.all()
    commands.register("cwe", {
        description = "Build with selections, brushes and undo",
        usage = "/cwe <wand|brush|set|walls|outline|replace|sphere|undo|sel|clear|pos1|pos2|gid|help>",
        permission = "op",
    }, onCweCommand)

    commands.register("givecwe", {
        description = "Get the selection stick",
        usage = "/givecwe",
        permission = "op",
    }, function(sender)
        local name = players.live(sender)
        if name then
            dispatch(sender, function() wands.giveStick(sender, name) end)
        end
    end)

    commands.register("gid", {
        description = "Show the held item id and meta",
        usage = "/gid",
        permission = "op",
    }, function(sender)
        local name = players.live(sender)
        if not name then
            return
        end
        dispatch(sender, function() toolcmds.gid(sender, name) end)
    end)
end

return register

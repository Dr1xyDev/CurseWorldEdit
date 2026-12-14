local players = import("util/players")
local dispatch = import("commands/dispatch")
local build = import("commands/build")
local toolcmds = import("commands/tools")
local selcmds = import("commands/select")
local history = import("commands/history")
local help = import("commands/help")

local function onCweCommand(sender, args)
    local name = players.live(sender)
    if not name then
        return
    end
    local sub = (args[1] or "help"):lower()
    local handlers = {
        wand = function() toolcmds.wand(sender, name, args[2]) end,
        set = function() build.set(sender, name, args[2]) end,
        walls = function() build.shape(sender, name, "walls", args[2]) end,
        outline = function() build.shape(sender, name, "outline", args[2]) end,
        replace = function() build.replace(sender, name, args[2], args[3]) end,
        sphere = function() build.sphere(sender, name, args[2], args[3]) end,
        brush = function() toolcmds.brush(sender, name, args[2], args[3]) end,
        undo = function() history.undo(sender, name) end,
        sel = function() selcmds.sel(sender, name) end,
        pos1 = function() selcmds.pos(sender, name, "p1", { args[2], args[3], args[4] }) end,
        pos2 = function() selcmds.pos(sender, name, "p2", { args[2], args[3], args[4] }) end,
        clear = function() selcmds.clear(sender, name) end,
        gid = function() toolcmds.gid(sender, name) end,
        help = function() help.show(sender) end,
    }
    dispatch(sender, handlers[sub] or handlers.help)
end

return onCweCommand

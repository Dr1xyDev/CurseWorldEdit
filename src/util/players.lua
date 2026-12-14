local text = import("util/text")

local players = {}

function players.live(sender)
    if sender.isConsole then
        text.tell(sender, nil, "This command is for players only")
        return nil
    end
    if not server.getPlayer(sender.name) then
        text.tell(sender, nil, "You are not online")
        return nil
    end
    return sender.name
end

function players.worldOf(name)
    return player.getWorld(name)
end

function players.holdsTool(name, toolId, toolName)
    local id, meta, count, cname = player.getHeldItem(name)
    return id == toolId and cname == toolName
end

return players

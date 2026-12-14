local config = import("config")

local text = {}

function text.tell(sender, name, msg)
    if sender then
        commands.reply(sender, config.TAG .. msg)
    elseif name then
        player.message(name, config.TAG .. msg)
    end
end

function text.round(v)
    return math.floor(v + 0.5)
end

function text.blocks(n)
    return n == 1 and "1 block" or (n .. " blocks")
end

return text

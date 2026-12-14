local config = import("config")
local state = import("state")
local text = import("util/text")
local blockspec = import("util/blockspec")
local wands = import("tools/wands")

local tell = text.tell
local toolcmds = {}

function toolcmds.brush(sender, name, spec, radiusArg)
    if (spec or ""):lower() == "off" then
        state.paint[name] = nil
        tell(sender, name, "Brush cleared")
        return
    end
    local id, meta = blockspec.parse(spec)
    if not id then
        tell(sender, name, "Usage: /cwe brush <id[:meta]> [radius] | off")
        return
    end
    local radius = math.min(math.max(text.round(tonumber(radiusArg) or 3), 1),
        config.MAX_BRUSH_RADIUS)
    state.paint[name] = { id = id, meta = meta, radius = radius }
    tell(sender, name, "Brush set: " .. blockspec.name(id, meta) .. " radius " .. radius)
end

function toolcmds.wand(sender, name, arg)
    local mode = (arg or "on"):lower()
    if mode == "off" then
        state.wandOn[name] = false
        tell(sender, name, "Wand off")
        return
    end
    if mode ~= "on" then
        tell(sender, name, "Usage: /cwe wand [on|off]")
        return
    end
    state.wandOn[name] = true
    wands.giveAxe(sender, name)
    if not state.paint[name] then
        tell(sender, name, "No brush set: /cwe brush <id[:meta]> [radius]")
    end
end

function toolcmds.gid(sender, name)
    local id, meta, count, cname = player.getHeldItem(name)
    if not id then
        tell(sender, name, "You are not online")
        return
    end
    if id == 0 or not count or count == 0 then
        tell(sender, name, "Nothing in hand")
        return
    end
    tell(sender, name, "Holding: " .. id .. ":" .. (meta or 0) .. " x" .. count ..
        (cname and (" (" .. cname .. ")") or ""))
end

return toolcmds

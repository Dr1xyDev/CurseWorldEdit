local config = import("config")
local state = import("state")
local text = import("util/text")
local blockspec = import("util/blockspec")
local selection = import("edit/selection")

local tell = text.tell
local selcmds = {}

local function point(p)
    return p and (p.x .. ", " .. p.y .. ", " .. p.z) or "none"
end

function selcmds.sel(sender, name)
    local s = state.sel[name]
    if not s or (not s.p1 and not s.p2) then
        tell(sender, name, "No selection")
        return
    end
    tell(sender, name, "Pos1: " .. point(s.p1) .. " | Pos2: " .. point(s.p2))
    if s.p1 and s.p2 then
        local sx = math.abs(s.p1.x - s.p2.x) + 1
        local sy = math.abs(s.p1.y - s.p2.y) + 1
        local sz = math.abs(s.p1.z - s.p2.z) + 1
        local vol = sx * sy * sz
        local over = vol > config.MAX_VOLUME and (", max " .. config.MAX_VOLUME) or ""
        tell(sender, name, "Size: " .. sx .. "x" .. sy .. "x" .. sz ..
            " (" .. text.blocks(vol) .. over .. ")")
    end
    local b = state.paint[name]
    if state.wandOn[name] then
        local brush = b and (blockspec.name(b.id, b.meta) .. " radius " .. b.radius) or "no brush"
        tell(sender, name, "Wand: on (" .. brush .. ")")
    else
        tell(sender, name, "Wand: off")
    end
end

function selcmds.pos(sender, name, which, args)
    local x, y, z
    if #args >= 3 then
        x, y, z = tonumber(args[1]), tonumber(args[2]), tonumber(args[3])
        if not (x and y and z) then
            tell(sender, name, "Usage: /cwe pos" .. which:sub(2) .. " [x y z]")
            return
        end
    else
        x, y, z = player.getPosition(name)
        if not x then
            tell(sender, name, "You are not online")
            return
        end
    end
    selection.setCorner(sender, name, which, text.round(x), text.round(y), text.round(z))
end

function selcmds.clear(sender, name)
    state.sel[name] = nil
    tell(sender, name, "Selection cleared")
end

return selcmds

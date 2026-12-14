local config = import("config")
local text = import("util/text")
local players = import("util/players")
local blockspec = import("util/blockspec")
local shapes = import("edit/shapes")
local undo = import("edit/undo")

local wands = {}

function wands.giveStick(sender, name)
    if player.giveItem(name, config.STICK_ID, 1, 0, config.STICK_NAME) then
        text.tell(sender, name, "Selection stick given: left tap pos1, right tap pos2")
    else
        text.tell(sender, name, "Inventory full")
    end
end

function wands.giveAxe(sender, name)
    if player.giveItem(name, config.AXE_ID, 1, 0, config.AXE_NAME) then
        text.tell(sender, name, "Paint axe given: tap a surface to paint")
    else
        text.tell(sender, name, "Inventory full")
    end
end

function wands.paintSphereAt(name, bx, by, bz, face, b)
    local off = config.FACE_OFF[face] or { 0, 0, 0 }
    local w = players.worldOf(name)
    if not w then
        return
    end
    local writes, batch = shapes.sphere(w, bx + off[1], by + off[2], bz + off[3],
        b.id, b.meta, b.radius)
    local n = undo.apply(w, writes)
    undo.push(name, batch)
    if n > 0 then
        text.tell(nil, name, "Painted " .. text.blocks(n) .. " of " .. blockspec.name(b.id, b.meta))
    else
        text.tell(nil, name, "Nothing to paint")
    end
end

return wands

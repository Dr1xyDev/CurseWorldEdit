local state = import("state")
local text = import("util/text")
local players = import("util/players")

local selection = {}

function selection.corners(sender, name)
    local s = state.sel[name]
    if not s or not s.p1 or not s.p2 then
        text.tell(sender, name, "Select both corners first")
        return nil
    end
    local p1, p2 = s.p1, s.p2
    local box = {
        math.min(p1.x, p2.x), math.min(p1.y, p2.y), math.min(p1.z, p2.z),
        math.max(p1.x, p2.x), math.max(p1.y, p2.y), math.max(p1.z, p2.z),
    }
    local y0, y1 = math.max(box[2], 0), math.min(box[5], 255)
    local vol = (box[4] - box[1] + 1) * (y1 - y0 + 1) * (box[6] - box[3] + 1)
    return box, vol
end

function selection.setCorner(sender, name, which, x, y, z)
    local s = state.sel[name]
    if not s then
        s = {}
        state.sel[name] = s
    end
    s[which] = { x = x, y = y, z = z }
    local label = which == "p1" and "Pos1" or "Pos2"
    text.tell(sender, name, label .. " set: " .. x .. ", " .. y .. ", " .. z)
    local w = players.worldOf(name)
    if w then
        local at = w:getBlock(x, y, z)
        if at > 0 then
            pcall(w.spawnBlockParticles, w, x, y, z, at, w:getBlockMeta(x, y, z))
        end
    end
end

return selection

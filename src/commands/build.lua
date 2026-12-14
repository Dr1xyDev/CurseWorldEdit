local config = import("config")
local state = import("state")
local text = import("util/text")
local players = import("util/players")
local blockspec = import("util/blockspec")
local shapes = import("edit/shapes")
local undo = import("edit/undo")
local selection = import("edit/selection")

local tell = text.tell
local build = {}

local function tooLarge(vol)
    return "Selection too large: " .. text.blocks(vol) .. " (max " .. config.MAX_VOLUME .. ")"
end

function build.set(sender, name, spec)
    local box, vol = selection.corners(sender, name)
    if not box then
        return
    end
    local id, meta = blockspec.parse(spec)
    if not id then
        tell(sender, name, "Usage: /cwe set <id[:meta]>")
        return
    end
    if vol > config.MAX_VOLUME then
        tell(sender, name, tooLarge(vol))
        return
    end
    local w = players.worldOf(name)
    if not w then
        return
    end
    local y0, y1 = math.max(box[2], 0), math.min(box[5], 255)
    local flat = w:getBlocks(box[1], y0, box[3], box[4], y1, box[6])
    if not flat then
        tell(sender, name, "Snapshot failed: limit is " .. text.blocks(config.MAX_VOLUME))
        return
    end
    local sx, sz = box[4] - box[1] + 1, box[6] - box[3] + 1
    local layer = sx * sz
    local cells = {}
    for i = 0, vol - 1 do
        local rem = i % layer
        cells[#cells + 1] = box[1] + rem // sz
        cells[#cells + 1] = y0 + i // layer
        cells[#cells + 1] = box[3] + rem % sz
        cells[#cells + 1] = flat[2 * i + 1]
        cells[#cells + 1] = flat[2 * i + 2]
    end
    local n = w:fill(box[1], y0, box[3], box[4], y1, box[6], id, meta)
    if n < 0 then
        tell(sender, name, "Fill failed: limit is " .. text.blocks(config.MAX_VOLUME))
        return
    end
    undo.push(name, cells)
    tell(sender, name, "Set " .. text.blocks(n) .. " to " .. blockspec.name(id, meta))
end

function build.shape(sender, name, kind, spec)
    local box, vol = selection.corners(sender, name)
    if not box then
        return
    end
    local id, meta = blockspec.parse(spec)
    if not id then
        tell(sender, name, "Usage: /cwe " .. kind .. " <id[:meta]>")
        return
    end
    if vol > config.MAX_VOLUME then
        tell(sender, name, tooLarge(vol))
        return
    end
    local w = players.worldOf(name)
    if not w then
        return
    end
    local writes, batch
    if kind == "walls" then
        writes, batch = shapes.walls(w, box, id, meta)
    else
        writes, batch = shapes.outline(w, box, id, meta)
    end
    local n = undo.apply(w, writes)
    undo.push(name, batch)
    local label = kind:sub(1, 1):upper() .. kind:sub(2)
    tell(sender, name, label .. ": " .. text.blocks(n) .. " of " .. blockspec.name(id, meta))
end

function build.replace(sender, name, fromSpec, toSpec)
    local box, vol = selection.corners(sender, name)
    if not box then
        return
    end
    local fromId, fromMeta = blockspec.parse(fromSpec)
    local toId, toMeta = blockspec.parse(toSpec)
    if not fromId or not toId then
        tell(sender, name, "Usage: /cwe replace <from[:meta]> <to[:meta]>")
        return
    end
    if vol > config.MAX_VOLUME then
        tell(sender, name, tooLarge(vol))
        return
    end
    local w = players.worldOf(name)
    if not w then
        return
    end
    local writes, batch = shapes.replace(w, box, fromId, fromMeta, toId, toMeta)
    local n = undo.apply(w, writes)
    undo.push(name, batch)
    local fromName = fromMeta and blockspec.name(fromId, fromMeta) or tostring(fromId)
    tell(sender, name, "Replaced " .. text.blocks(n) .. " of " .. fromName ..
        " with " .. blockspec.name(toId, toMeta))
end

function build.sphere(sender, name, spec, radiusArg)
    local s = state.sel[name]
    if not s or not s.p1 then
        tell(sender, name, "Set pos1 first")
        return
    end
    local id, meta = blockspec.parse(spec)
    if not id then
        tell(sender, name, "Usage: /cwe sphere <id[:meta]> [radius]")
        return
    end
    local radius = math.min(math.max(text.round(tonumber(radiusArg) or 4), 1), 12)
    local w = players.worldOf(name)
    if not w then
        return
    end
    local writes, batch = shapes.sphere(w, s.p1.x, s.p1.y, s.p1.z, id, meta, radius)
    local n = undo.apply(w, writes)
    undo.push(name, batch)
    tell(sender, name, "Sphere radius " .. radius .. ": " .. text.blocks(n) ..
        " of " .. blockspec.name(id, meta))
end

return build

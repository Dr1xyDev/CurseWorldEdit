local undo = import("edit/undo")

local shapes = {}

function shapes.walls(w, box, id, meta)
    local writes, batch = {}, {}
    local x0, z0, x1, z1 = box[1], box[3], box[4], box[6]
    for y = math.max(box[2] + 1, 0), math.min(box[5] - 1, 255) do
        for x = x0, x1 do
            for z = z0, z1 do
                if x == x0 or x == x1 or z == z0 or z == z1 then
                    undo.stamp(writes, batch, w, x, y, z, id, meta)
                end
            end
        end
    end
    return writes, batch
end

function shapes.outline(w, box, id, meta)
    local writes, batch = {}, {}
    local x0, y0, z0, x1, y1, z1 = box[1], box[2], box[3], box[4], box[5], box[6]
    for y = math.max(y0, 0), math.min(y1, 255) do
        for x = x0, x1 do
            for z = z0, z1 do
                if x == x0 or x == x1 or y == y0 or y == y1 or z == z0 or z == z1 then
                    undo.stamp(writes, batch, w, x, y, z, id, meta)
                end
            end
        end
    end
    return writes, batch
end

function shapes.sphere(w, cx, cy, cz, id, meta, radius)
    local writes, batch = {}, {}
    local r2 = radius * radius + radius * 0.8
    for dx = -radius, radius do
        for dy = -radius, radius do
            local dx2dy2 = dx * dx + dy * dy
            for dz = -radius, radius do
                if dx2dy2 + dz * dz <= r2 then
                    local x, y, z = cx + dx, cy + dy, cz + dz
                    if y >= 0 and y <= 255 then
                        undo.stamp(writes, batch, w, x, y, z, id, meta)
                    end
                end
            end
        end
    end
    return writes, batch
end

function shapes.replace(w, box, fromId, fromMeta, toId, toMeta)
    local writes, batch = {}, {}
    for x = box[1], box[4] do
        for y = math.max(box[2], 0), math.min(box[5], 255) do
            for z = box[3], box[6] do
                if w:getBlock(x, y, z) == fromId and
                    (fromMeta == nil or w:getBlockMeta(x, y, z) == fromMeta) then
                    undo.stamp(writes, batch, w, x, y, z, toId, toMeta)
                end
            end
        end
    end
    return writes, batch
end

return shapes

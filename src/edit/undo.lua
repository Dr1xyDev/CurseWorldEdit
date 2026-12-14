local config = import("config")
local state = import("state")

local undo = {}

function undo.snapshot(list, w, x, y, z)
    list[#list + 1] = x
    list[#list + 1] = y
    list[#list + 1] = z
    list[#list + 1] = w:getBlock(x, y, z)
    list[#list + 1] = w:getBlockMeta(x, y, z)
end

function undo.push(name, batch)
    if #batch == 0 then
        return
    end
    local st = state.undo[name]
    if not st then
        st = {}
        state.undo[name] = st
    end
    st[#st + 1] = batch
    while #st > config.MAX_UNDO_STACK do
        table.remove(st, 1)
    end
end

function undo.apply(w, writes)
    if #writes == 0 then
        return 0
    end
    return w:setBlocks(writes)
end

function undo.stamp(writes, batch, w, x, y, z, id, meta)
    undo.snapshot(batch, w, x, y, z)
    writes[#writes + 1] = x
    writes[#writes + 1] = y
    writes[#writes + 1] = z
    writes[#writes + 1] = id
    writes[#writes + 1] = meta
end

return undo

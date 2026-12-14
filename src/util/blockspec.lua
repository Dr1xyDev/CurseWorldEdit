local blockspec = {}

function blockspec.parse(spec)
    if type(spec) ~= "string" then
        return nil
    end
    local idPart, metaPart = spec:match("^(%d+):(%d+)$")
    if not idPart then
        idPart = spec:match("^(%d+)$")
    end
    if not idPart then
        return nil
    end
    local id = tonumber(idPart)
    if id > 255 then
        return nil
    end
    local meta = 0
    if metaPart then
        meta = tonumber(metaPart)
        if meta > 15 then
            return nil
        end
    end
    return id, meta
end

function blockspec.name(id, meta)
    return tostring(id) .. (meta and meta > 0 and (":" .. meta) or "")
end

return blockspec

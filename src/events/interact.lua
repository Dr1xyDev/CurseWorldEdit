local config = import("config")
local state = import("state")
local text = import("util/text")
local selection = import("edit/selection")
local wands = import("tools/wands")

local interact = {}

local function onInteract(e)
    local name = e.player
    local left = e.action == "left_click_block"
    local right = e.action == "right_click_block"
    if not left and not right then
        return
    end
    local id, meta, count, cname = player.getHeldItem(name)
    local x = math.floor(e.x or 0)
    local y = math.floor(e.y or 0)
    local z = math.floor(e.z or 0)
    if id == config.STICK_ID and cname == config.STICK_NAME then
        e.cancel()
        selection.setCorner(nil, name, left and "p1" or "p2", x, y, z)
    elseif id == config.AXE_ID and cname == config.AXE_NAME and state.wandOn[name] then
        e.cancel()
        local b = state.paint[name]
        if not b then
            text.tell(nil, name, "No brush set: /cwe brush <id[:meta]> [radius]")
            return
        end
        wands.paintSphereAt(name, x, y, z, e.face, b)
    end
end

function interact.register()
    events.on("PlayerInteract", function(e)
        if not e or not e.player then
            return
        end
        local ok, err = pcall(onInteract, e)
        if not ok then
            log.error("Interact error: " .. tostring(err))
        end
    end)
end

return interact

local config = import("config")
local state = import("state")
local players = import("util/players")

local block_break = {}

local function onBreak(e)
    if not e or not e.player then
        return
    end
    if players.holdsTool(e.player, config.STICK_ID, config.STICK_NAME) then
        e.cancel()
    elseif players.holdsTool(e.player, config.AXE_ID, config.AXE_NAME) and state.wandOn[e.player] then
        e.cancel()
    end
end

function block_break.register()
    events.on("BlockBreak", function(e)
        local ok, err = pcall(onBreak, e)
        if not ok then
            log.error("Break error: " .. tostring(err))
        end
    end)
end

return block_break

local config = import("config")

local function dispatch(sender, handler)
    local ok, err = pcall(handler)
    if not ok then
        log.error("Command error: " .. tostring(err))
        commands.reply(sender, config.TAG .. "Command failed: check the server log")
    end
end

return dispatch

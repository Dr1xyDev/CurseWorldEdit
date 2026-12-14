local state = import("state")
local text = import("util/text")
local players = import("util/players")
local undo = import("edit/undo")

local history = {}

function history.undo(sender, name)
    local st = state.undo[name]
    if not st or #st == 0 then
        text.tell(sender, name, "Nothing to undo")
        return
    end
    local batch = table.remove(st)
    local w = players.worldOf(name)
    if not w then
        return
    end
    local n = undo.apply(w, batch)
    text.tell(sender, name, "Undid " .. text.blocks(n) .. " (" .. #st .. " left)")
end

return history

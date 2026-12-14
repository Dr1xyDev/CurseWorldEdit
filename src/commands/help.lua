local config = import("config")
local text = import("util/text")

local help = {}

local LINES = {
    "/givecwe: get the selection stick",
    "/gid: show the held item id and meta",
    "/cwe pos1|pos2 [x y z]: set a corner",
    "/cwe sel: show the selection",
    "/cwe clear: clear the selection",
    "/cwe set <id[:meta]>: fill the selection",
    "/cwe walls <id[:meta]>: build the side walls",
    "/cwe outline <id[:meta]>: build the outer frame",
    "/cwe replace <from[:meta]> <to[:meta]>: swap blocks",
    "/cwe sphere <id[:meta]> [radius]: build a sphere on pos1",
    "/cwe brush <id[:meta]> [radius]: set the paint block",
    "/cwe wand [on|off]: toggle the paint axe",
    "/cwe undo: revert the last action",
}

function help.show(sender)
    text.tell(sender, nil, "CurseWorldEdit v" .. config.VERSION)
    for _, line in ipairs(LINES) do
        text.tell(sender, nil, line)
    end
end

return help

local state = {}

function state.reset()
    state.sel = {}
    state.paint = {}
    state.wandOn = {}
    state.undo = {}
end

state.reset()

return state

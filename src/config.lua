local config = {
    VERSION = "1.0.0",

    STICK_ID = 280,
    STICK_NAME = "§bCurseWorldEdit Brush",
    AXE_ID = 286,
    AXE_NAME = "§6CWE Brush",

    MAX_VOLUME = 32768,
    MAX_BRUSH_RADIUS = 6,
    MAX_UNDO_STACK = 5,

    TAG = "§b[CWE]§r ",

    FACE_OFF = {
        [0] = { 0, -1, 0 },
        [1] = { 0, 1, 0 },
        [2] = { 0, 0, -1 },
        [3] = { 0, 0, 1 },
        [4] = { -1, 0, 0 },
        [5] = { 1, 0, 0 },
    },
}

return config

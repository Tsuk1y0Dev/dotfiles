-- Main physical display configuration
hl.monitor({
    output = "eDP-1",
    mode = "1920x1080@60",
    position = "0x0",
    scale = 1,
})

-- Virtual headless display for recording and streaming
hl.monitor({
    output = "HEADLESS-1",
    mode = "1920x1080@60",
    position = "auto",
    scale = 1,
})

-- Workspace rules for the virtual monitor
hl.workspace_rule({
    workspace = "9",
    monitor = "HEADLESS-1",
    default = true,
})


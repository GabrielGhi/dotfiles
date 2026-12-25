-- Monitor wiki https://wiki.hypr.land/Configuring/Basics/Monitors/
-- Example: output can be found with hyprctl monitors. Edit variables.lua for the monitor outputs instead of here directly
-- hl.monitor({
--     output    = MONITOR1,
--     mode      = "1920x1080@60",
--     position  = "0x0",
--     scale     = "1",
-- })

-- Principal: ASUS QHD
hl.monitor({
    output   = "DP-1",
    mode     = "2560x1440@200",
    position = "0x0",
    scale    = 1,
    vrr = 2,
})

-- Secundário: Dell em pé, à direita
hl.monitor({
    output    = "DP-2",
    mode      = "1920x1080@60",
    position  = "2560x-400",
    scale     = 1,
    transform = 3,
})

hl.workspace_rule({ workspace = "1", monitor = "DP-1", default = true })
hl.workspace_rule({ workspace = "10", monitor = "DP-2", default = true })

hl.config({ cursor = { default_monitor = "DP-1" } })
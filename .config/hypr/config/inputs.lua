-- Input configuration

hl.config({
    input = {
        -- sensitivity = -0.25,
        accel_profile = "flat",
    },
    -- Uncomment the section below to enable software cursors; this can help with cursor display or behavior issues
    -- cursor = {
    --     no_hardware_cursors = 1,
    -- },
})

hl.gesture({ fingers = 4, direction = "horizontal", action = "workspace" })
-- function action: closes once at the end of the swipe (no shrink animation that gets stuck if the app asks "are you sure?")
hl.gesture({ fingers = 3, direction = "down", action = function() hl.dispatch(hl.dsp.window.close()) end })
hl.gesture({ fingers = 3, direction = "up",         action = "fullscreen" })

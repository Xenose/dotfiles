
local m = {}
local workspaces = require("lua.workspaces")

function m.brightness(step)
    local op = ""
    local monitors = hl.my_config.monitors
    local output = ""

    if step > 0 then 
        op = "+ " .. step
    else
        op = "- " .. math.abs(step)
    end

    for k, v in pairs(monitors.outputs) do
        if nil == v.id then
            goto _continue_
        end

        if "monitor" == v.type then
            output = output .. "ddcutil --display " .. v.id .. " setvcp 10 " .. op .. ";"
        end

        ::_continue_::
    end

    hl.dsp.exec_cmd(output)
end

-- local closeWindowBind = 
-- closeWindowBind:set_enabled(false)
--
-- Example binds, see https://wiki.hypr.land/Configuring/Basics/Binds/ for more
function m.init()
    local main_mod  = hl.my_config.mod_key
    local runner    = hl.my_config.runner
    local terminal  = hl.my_config.terminal
    local monitors  = hl.my_config.monitors

    if nil == main_mod then
        main_mod = "SUPER"
    end

    bindings = {
        { short = main_mod .. " + p",           cmd = hl.dsp.exec_cmd(runner) },
        { short = main_mod .. " + return",      cmd = hl.dsp.exec_cmd(terminal) },
        { short = main_mod .. " + SHIFT + Q",   cmd = hl.dsp.window.close() },
        { short = main_mod .. " + F",           cmd = hl.dsp.window.fullscreen() },

        -- Primary movement
        { short = main_mod .. " + h",           cmd = hl.dsp.focus({ direction = "left" }) },
        { short = main_mod .. " + l",           cmd = hl.dsp.focus({ direction = "right" }) },
        { short = main_mod .. " + j",           cmd = hl.dsp.focus({ direction = "up" }) },
        { short = main_mod .. " + k",           cmd = hl.dsp.focus({ direction = "down" }) },

        -- Example special workspace (scratchpad)
        { short = main_mod .. " + S",           cmd = hl.dsp.workspace.toggle_special("magic") },
        { short = main_mod .. " + SHIFT + S",   cmd = hl.dsp.window.move({ workspace = "special:magic" }) },

        -- Scroll through existing workspaces with main_mod + scroll
        { short = main_mod .. " + mouse_down",  cmd = hl.dsp.focus({ workspace = "e+1" }) },
        { short = main_mod .. " + mouse_up",    cmd = hl.dsp.focus({ workspace = "e-1" }) },

        -- Move/resize windows with main_mod + LMB/RMB and dragging
        { short = main_mod .. " + mouse:272",   cmd = hl.dsp.window.drag(),   { mouse = true } },
        { short = main_mod .. " + mouse:273",   cmd = hl.dsp.window.resize(), { mouse = true } },

        -- Laptop multimedia keys for volume and LCD brightness
        { short = "XF86AudioRaiseVolume",       cmd = hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"), { locked = true, repeating = true } },
        { short = "XF86AudioLowerVolume",       cmd = hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),      { locked = true, repeating = true } },
        { short = "XF86AudioMute",              cmd = hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),     { locked = true, repeating = true } },
        { short = "XF86AudioMicMute",           cmd = hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),   { locked = true, repeating = true } },

        -- { short = "XF86MonBrightnessUp",        cmd = hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"),                  { locked = true, repeating = true } },
        -- { short = "XF86MonBrightnessDown",      cmd = hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"),                  { locked = true, repeating = true } },
        
        -- { short = "XF86MonBrightnessUp",   cmd = function() m:brightness(10) end,  { locked = true, repeating = true } },
        -- { short = "XF86MonBrightnessDown", cmd = function() m:brightness(-10) end, { locked = true, repeating = true } },
        
        -- { short = main_mod .. " + n",  cmd = function() m.brightness(50) end,  { locked = true, repeating = true } },
        -- { short = main_mod .. " + m",  cmd = function() m.brightness(-50) end,  { locked = true, repeating = true } },
        -- { short = main_mod .. " + m",  cmd = function() m:brightness(-50) end, { locked = true, repeating = true } },

        -- { short = main_mod .. " + n",      cmd = hl.dsp.exec_cmd("ddcutil --bus 9 --noverify setvcp 10 + 20; ddcutil --bus 10 --noverify setvcp 10 + 20"),  { locked = true, repeating = true } },
        -- { short = main_mod .. " + m",      cmd = hl.dsp.exec_cmd("ddcutil --bus 9 --noverify setvcp 10 - 20; ddcutil --bus 10 --noverify setvcp 10 - 20"),  { locked = true, repeating = true } },

        -- Requires playerctl
        { short = "XF86AudioNext",              cmd = hl.dsp.exec_cmd("playerctl next"),       { locked = true } },
        { short = "XF86AudioPause",             cmd = hl.dsp.exec_cmd("playerctl play-pause"), { locked = true } },
        { short = "XF86AudioPlay",              cmd = hl.dsp.exec_cmd("playerctl play-pause"), { locked = true } },
        { short = "XF86AudioPrev",              cmd = hl.dsp.exec_cmd("playerctl previous"),   { locked = true } },
    }

    workspaces.create(main_mod)

    for k, i in ipairs(bindings) do
        hl.bind(i.short, i.cmd)
    end

end

return m

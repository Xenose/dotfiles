local m = {}

-- local closeWindowBind = 
-- closeWindowBind:set_enabled(false)
function m:init()
    hl.my_config = {
        runner      = "rofi -show drun",
        terminal    = "foot",
        mod_key     = "SUPER",

        -- Hyprland direct config
        hyprland    = {
            input = {
                kb_layout  = "us",
                kb_variant = "",
                kb_model   = "",
                kb_options = "",
                kb_rules   = "",

                follow_mouse = false,

                sensitivity = 0, -- -1.0 - 1.0, 0 means no modification.

                touchpad = {
                    natural_scroll = false,
                },
            },

            misc = {
                force_default_wallpaper = 0,        -- Set to 0 or 1 to disable the anime mascot wallpapers
                disable_hyprland_logo   = false     -- If true disables the random hyprland logo / anime girl background.
            },

            -- See https://wiki.hypr.land/Configuring/Layouts/Scrolling-Layout/ for more
            scrolling = {
                fullscreen_on_one_column = true,
            },

            -- See https://wiki.hypr.land/Configuring/Layouts/Master-Layout/ for more
            master = {
                new_status = "master",
            },

            -- See https://wiki.hypr.land/Configuring/Layouts/Dwindle-Layout/ for more
            dwindle = {
                preserve_split = true, -- You probably want this
            },

            -- Refer to https://wiki.hypr.land/Configuring/Basics/Variables/
            general = {
                gaps_in  = 5,
                gaps_out = 20,

                border_size = 2,

                col = {
                    active_border   = { colors = {"rgba(33ccffee)", "rgba(00ff99ee)"}, angle = 45 },
                    inactive_border = "rgba(595959aa)",
                },

                -- Set to true to enable resizing windows by clicking and dragging on borders and gaps
                resize_on_border = false,

                -- Please see https://wiki.hypr.land/Configuring/Advanced-and-Cool/Tearing/ before you turn this on
                allow_tearing = false,

                layout = "dwindle",
            },

            decoration = {
                rounding       = 10,
                rounding_power = 2,

                -- Change transparency of focused and unfocused windows
                active_opacity   = 1.0,
                inactive_opacity = 1.0,

                shadow = {
                    enabled      = true,
                    range        = 4,
                    render_power = 3,
                    color        = 0xee1a1a1a,
                },

                blur = {
                    enabled   = true,
                    size      = 3,
                    passes    = 1,
                    vibrancy  = 0.1696,
                },
            },

            animations = {
                enabled = true,
            },
        }
    }

    local conf = hl.my_config

    hl.config(conf.hyprland)
end

return m

local m = {}

function m.create(mod)
    local wk = {
        focus = {
            { short = mod .. " + 1", opts = { workspace = 1  }},
            { short = mod .. " + 2", opts = { workspace = 2  }},
            { short = mod .. " + 3", opts = { workspace = 3  }},
            { short = mod .. " + 4", opts = { workspace = 4  }},
            { short = mod .. " + 5", opts = { workspace = 5  }},
            { short = mod .. " + 6", opts = { workspace = 6  }},
            { short = mod .. " + 7", opts = { workspace = 7  }},
            { short = mod .. " + 8", opts = { workspace = 8  }},
            { short = mod .. " + 9", opts = { workspace = 9  }},
            { short = mod .. " + 0", opts = { workspace = 10 }},

            { short = mod .. " + F1",  opts = { workspace = 11 }},
            { short = mod .. " + F2",  opts = { workspace = 12 }},
            { short = mod .. " + F3",  opts = { workspace = 13 }},
            { short = mod .. " + F4",  opts = { workspace = 14 }},
            { short = mod .. " + F5",  opts = { workspace = 15 }},
            { short = mod .. " + F6",  opts = { workspace = 16 }},
            { short = mod .. " + F7",  opts = { workspace = 17 }},
            { short = mod .. " + F8",  opts = { workspace = 18 }},
            { short = mod .. " + F9",  opts = { workspace = 19 }},
            { short = mod .. " + F10", opts = { workspace = 21 }},
        },

        move = {
            { short = mod .. " + SHIFT + 1", opts = { workspace = 1  }},
            { short = mod .. " + SHIFT + 2", opts = { workspace = 2  }},
            { short = mod .. " + SHIFT + 3", opts = { workspace = 3  }},
            { short = mod .. " + SHIFT + 4", opts = { workspace = 4  }},
            { short = mod .. " + SHIFT + 5", opts = { workspace = 5  }},
            { short = mod .. " + SHIFT + 6", opts = { workspace = 6  }},
            { short = mod .. " + SHIFT + 7", opts = { workspace = 7  }},
            { short = mod .. " + SHIFT + 8", opts = { workspace = 8  }},
            { short = mod .. " + SHIFT + 9", opts = { workspace = 9  }},
            { short = mod .. " + SHIFT + 0", opts = { workspace = 10 }},

            { short = mod .. " + SHIFT + F1",  opts = { workspace = 11 }},
            { short = mod .. " + SHIFT + F2",  opts = { workspace = 12 }},
            { short = mod .. " + SHIFT + F3",  opts = { workspace = 13 }},
            { short = mod .. " + SHIFT + F4",  opts = { workspace = 14 }},
            { short = mod .. " + SHIFT + F5",  opts = { workspace = 15 }},
            { short = mod .. " + SHIFT + F6",  opts = { workspace = 16 }},
            { short = mod .. " + SHIFT + F7",  opts = { workspace = 17 }},
            { short = mod .. " + SHIFT + F8",  opts = { workspace = 18 }},
            { short = mod .. " + SHIFT + F9",  opts = { workspace = 19 }},
            { short = mod .. " + SHIFT + F10", opts = { workspace = 21 }},
        },

        rules = {
            { opts = { workspace = "1",     monitor = "DP-1" }},
            { opts = { workspace = "2",     monitor = "DP-1" }},
            { opts = { workspace = "3",     monitor = "DP-1" }},
            { opts = { workspace = "4",     monitor = "DP-1" }},
            { opts = { workspace = "5",     monitor = "DP-1" }},
            { opts = { workspace = "6",     monitor = "DP-1" }},
            { opts = { workspace = "7",     monitor = "DP-1" }},
            { opts = { workspace = "8",     monitor = "DP-1" }},
            { opts = { workspace = "9",     monitor = "DP-1" }},
            { opts = { workspace = "10",    monitor = "DP-1" }},

            { opts = { workspace = "11",    monitor = "DP-2" }},
            { opts = { workspace = "12",    monitor = "DP-2" }},
            { opts = { workspace = "13",    monitor = "DP-2" }},
            { opts = { workspace = "14",    monitor = "DP-2" }},
            { opts = { workspace = "15",    monitor = "DP-2" }},

            { opts = { workspace = "16",    monitor = "HDMI-A-1" }},
            { opts = { workspace = "17",    monitor = "HDMI-A-1" }},
            { opts = { workspace = "18",    monitor = "HDMI-A-1" }},
            { opts = { workspace = "19",    monitor = "HDMI-A-1" }},
            { opts = { workspace = "21",    monitor = "HDMI-A-1" }},
        }
    }

    for k, v in ipairs(wk.focus) do
        hl.bind(v.short, hl.dsp.focus(v.opts))
    end

    for k, v in ipairs(wk.move) do
        hl.bind(v.short, hl.dsp.window.move(v.opts))
    end

    for k, v in ipairs(wk.rules) do
        hl.workspace_rule(v.opts)
    end
end

return m

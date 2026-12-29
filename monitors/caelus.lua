return {
    center = { 
        type = "monitor",
        id = 1,
        workspaces = { 1, 2, 3, 4, 5, 6, 7, 8, 9, 10 },
        conf = { 
            output = "DP-1",
            mode = "3440x1440@144",
            position = "2560x1080",
            scale = 1 
        }
    },

    left = { 
        type = "monitor", 
        id = 2,
        conf = { 
            output = "DP-2",
            mode = "2560x1440@165",
            position = "0x1080",
            scale = 1 
        }
    },

    top = { 
        type = "monitor", 
        id = nil,
        conf = { 
            output = "HDMI-A-1",
            mode = "1920x1080@75",
            position = "3320x0",
            scale = 1 
        }
    },
}

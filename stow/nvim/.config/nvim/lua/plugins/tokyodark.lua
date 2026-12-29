td = require("tokyodark")

opts = {
    transparent_background = true,
    gamma = 1.00,
    terminal_colors = true,
}

td.setup(opts)
vim.cmd [[colorscheme tokyodark]]

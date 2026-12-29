
-- path for spice development
local spice_dev_path = vim.fn.expand('~') .. '/Projects/spice.nvim'
vim.opt.runtimepath:prepend(spice_dev_path)

local system = require("system")

vim.pack.add({{ src = "https://github.com/Xenose/spice.nvim"}})

local config = {}
local spice = require("spice")
local repo  = require("spice.repo")

config.platform = system.name()
config.state = spice.init()

config.pkgs = {
    -- deps
    mason           = repo.pkgs.mason,
    mini_icons      = repo.pkgs.mini_icons,
    nui             = repo.pkgs.nui,
    plenary         = repo.pkgs.plenary,
    web_devicons    = repo.pkgs.web_devicons,

    -- plugins
    alpha           = repo.pkgs.alpha,
    codesnap        = repo.pkgs.codesnap,
    gitsigns        = repo.pkgs.gitsigns,
    hardtime        = repo.pkgs.hardtime,
    lsp_lines       = repo.pkgs.lsp_lines,
    lualine         = repo.pkgs.lualine,
    neogit          = repo.pkgs.neogit,
    nocie           = repo.pkgs.noice,
    notify          = repo.pkgs.notify,
    oil             = repo.pkgs.oil,
    telescope       = repo.pkgs.telescope,
    toggleterm      = repo.pkgs.toggleterm,

    -- themes
    tokyodark       = repo.pkgs.tokyodark,

   -- lsp : TODO lsp path causes startup issues
   bashls          = repo.pkgs.bash_lsp,
   clangd          = repo.pkgs.clangd,
   dap_python      = repo.pkgs.dap_python,
   pyright         = repo.pkgs.pyright,
   qml_lsp         = repo.pkgs.qml_lsp,
   ruff            = repo.pkgs.ruff,
}

spice.install(config.state, config.pkgs)
config.loaded = spice.load(config.state)

-- Core configurations
require("options").init(config)
require("shortcuts").init(config)

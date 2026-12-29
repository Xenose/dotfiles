
local tb = {}

function tb.init(config) 
    vim.g.mapleader = " "

    --[[
    -- This allows visual mode to mode blocks of code
    -- using the J and K keys.
    ]]--
    vim.keymap.set("v", "J", ":m '>+1<CR>gv=gv")
    vim.keymap.set("v", "K", ":m '<-2<CR>gv=gv")

    --[[
    -- These keybindings allows for neovim
    -- to move between tabs using the h and l keys
    -- when \ (leader) is pressed  
    ]]--
    vim.keymap.set("n", "<leader>h", ":tabp<CR>")
    vim.keymap.set("n", "<leader>l", ":tabn<CR>")

    -- vim.keymap.set("n", "<leader>u", vim.cmd.UndotreeToggle)

    -- Pane changing
    vim.keymap.set("n", "<c-h>", ":wincmd h<CR>")
    vim.keymap.set("n", "<c-j>", ":wincmd j<CR>")
    vim.keymap.set("n", "<c-k>", ":wincmd k<CR>")
    vim.keymap.set("n", "<c-l>", ":wincmd l<CR>")

    -- allows us to bring up the file manager
    if config.loaded.oil then
        vim.keymap.set("n", "<leader>pv", ":Oil<CR>");
    else
        vim.keymap.set("n", "<leader>pv", ":Ex<CR>");
    end

    if config.loaded.toggleterm then
        vim.keymap.set({ "n", "i" }, "<C-F8>", ":ToggleTerm<CR>");
        vim.keymap.set({ "t" }, "<C-F8>", "<C-\\><C-n>:ToggleTerm<CR>");
    end

    -- Telescope shortcuts
    if config.loaded.telescope then
        local telescope = require('telescope')
        local builtin = require('telescope.builtin')

        vim.keymap.set('n', '<leader>ps', builtin.live_grep, {})
        vim.keymap.set('n', '<leader>pf', builtin.find_files, {})
        vim.keymap.set('n', '<leader>pg', builtin.git_files, {})

        if config.loaded.notify then
            vim.keymap.set('n', '<leader>pn', function()
                telescope.extensions.notify.notify()
            end, { desc = "Telescope: View notifications" })
        end
    end
end

return tb

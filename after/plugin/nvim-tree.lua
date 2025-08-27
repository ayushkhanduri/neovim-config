vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

vim.opt.termguicolors = true

local nvimTree = require('nvim-tree')
local nvimTreeApi = require('nvim-tree.api')

-- OR setup with some options
nvimTree.setup({
    sort_by = "case_sensitive",
    view = {
        width = 30,
    },
    renderer = {
        group_empty = true,
    },
    filters = {
        dotfiles = true,
    },
--    on_attach = my_on_attach
})

vim.keymap.set('n', '<leader>tt',nvimTreeApi.tree.toggle)

-- Aparência
lvim.colorscheme = "tokyonight"
vim.g.have_nerd_font = true
lvim.use_icons = true

-- Interface
lvim.transparent_window = false
lvim.format_on_save.enabled = true

-- Número de linhas
vim.opt.number = true
vim.opt.relativenumber = true

-- Indentação
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true

-- Clipboard
vim.opt.clipboard = "unnamedplus"

-- Plugins adicionais
lvim.plugins = {
    {
        "folke/tokyonight.nvim",
    },
    {
        "nvim-tree/nvim-tree.lua",
    },
    {
        "folke/trouble.nvim",
    },
}
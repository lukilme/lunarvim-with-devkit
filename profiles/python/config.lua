-- =========================
-- Perfil: Python
-- =========================

-- Aparência (herdado do base)
lvim.colorscheme = "tokyonight"
vim.g.have_nerd_font = true
lvim.use_icons = true

-- Interface
lvim.transparent_window = false
lvim.format_on_save.enabled = true

-- Número de linhas
vim.opt.number = true
vim.opt.relativenumber = true

-- Indentação Python (PEP 8)
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true

-- Clipboard
vim.opt.clipboard = "unnamedplus"

-- LSP: pyright
vim.list_extend(lvim.lsp.automatic_configuration.skipped_servers, {})
require("lvim.lsp.manager").setup("pyright")

-- Formatadores
local formatters = require "lvim.lsp.null-ls.formatters"
formatters.setup {
    { command = "black",  filetypes = { "python" } },
    { command = "isort",  filetypes = { "python" } },
}

-- Linters
local linters = require "lvim.lsp.null-ls.linters"
linters.setup {
    { command = "flake8", filetypes = { "python" } },
}

-- DAP: debugpy
local dap = require "dap"
dap.adapters.python = {
    type = "executable",
    command = "python3",
    args = { "-m", "debugpy.adapter" },
}
dap.configurations.python = {
    {
        type = "python",
        request = "launch",
        name = "Launch file",
        program = "${file}",
        pythonPath = function()
            local venv = os.getenv("VIRTUAL_ENV")
            if venv then
                return venv .. "/bin/python"
            end
            return "python3"
        end,
    },
}

-- Plugins adicionais
lvim.plugins = {
    { "folke/tokyonight.nvim" },
    { "nvim-tree/nvim-tree.lua" },
    { "folke/trouble.nvim" },
    -- Visualização de erros de tipo inline
    { "jubnzv/virtual-types.nvim" },
}

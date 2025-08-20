-- ===============================
-- Basic settings
-- ===============================
vim.cmd("set expandtab")
vim.cmd("set tabstop=2")
vim.cmd("set softtabstop=2")
vim.cmd("set shiftwidth=2")
vim.opt.clipboard = "unnamedplus"
vim.g.mapleader = " "

-- ===============================
-- lazy.nvim bootstrap
-- ===============================
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable",
    lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

-- ===============================
-- Plugins
-- ===============================
local plugins = {
--  { "nvim-lua/plenary.nvim" },
-- { "nvim-tree/nvim-tree.lua" },
  {"nvim-neo-tree/neo-tree.nvim",
    branch = "v3.x",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "MunifTanjim/nui.nvim",
      "nvim-tree/nvim-web-devicons", -- optional, but recommended
    },
  },
    -- lazy = false, -- neo-tree will lazily load itself
  { "catppuccin/nvim", name = "catppuccin", priority = 1000 },
  { "nvim-telescope/telescope.nvim", tag = "0.1.8", dependencies = { "nvim-lua/plenary.nvim" } },
  { "nvim-treesitter/nvim-treesitter", branch = "master", lazy = false, build = ":TSUpdate" }
}

local opts = { defaults = { lazy = false }, install = { missing = true } }

require("lazy").setup(plugins, opts)


-- ===============================
-- nvim-tree setup
-- ===============================
--[[require("nvim-tree").setup {
  view = { width = 30, side = "left" },
  actions = { open_file = { quit_on_open = true } },
}
vim.keymap.set("n", "<leader>e", ":NvimTreeToggle<CR>")]]

-- ===============================
-- Telescope setup
-- ===============================
local builtin = require("telescope.builtin")
vim.keymap.set('n', '<C-p>', builtin.find_files, {})
vim.keymap.set('n', '<leader>fg', builtin.live_grep, {})

-- ===============================
-- Treesitter setup
-- ===============================
require("nvim-treesitter.configs").setup({
  ensure_installed = { "lua", "javascript", "python" },
  highlight = { enable = true },
  indent = { enable = true },
})

-- ===============================
-- Theme
-- ===============================
require("catppuccin").setup()
vim.cmd.colorscheme "catppuccin"

-- ===============================
-- Keymaps
-- ===============================
-- Insert mode escape
vim.keymap.set('i', 'jk', '<Esc>')
vim.keymap.set('i', 'JK', '<Esc>')

-- Visual/Normal mode movement
vim.keymap.set({'n','v'}, 'j', 'gj')
vim.keymap.set({'n','v'}, 'k', 'gk')
vim.keymap.set({'n','v'}, 'H', '{') -- may override, comment if conflict
vim.keymap.set({'n','v'}, 'L', '}') -- may override, comment if conflict
vim.keymap.set({'n','v'}, 'K', '<C-b>')
vim.keymap.set({'n','v'}, 'J', '<C-f>')
vim.keymap.set({'n','v'}, ';', ':')

-- call Neo file
vim.keymap.set('n','<leader>n', ':Neotree filesystem reveal left<CR>', {})

-- Optional: move line with Alt+j / Alt+k
-- vim.keymap.set('n', '<A-j>', 'ddp')
-- vim.keymap.set('n', '<A-k>', 'ddkP')


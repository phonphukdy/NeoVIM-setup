vim.cmd("set expandtab")
vim.cmd("set tabstop=2")
vim.cmd("set softtabstop=2")
vim.cmd("set shiftwidth=2")
vim.opt.clipboard = "unnamedplus"
vim.g.mapleader = " "


-- lazy.nvim bootstrap
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable", -- latest stable release
    lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

-- Plugins list
local plugins = {
  {
    "catppuccin/nvim",
    name = "catppuccin",
    priority = 1000
  },
  {
    "nvim-telescope/telescope.nvim",
    tag = "0.1.8",
    dependencies = { "nvim-lua/plenary.nvim" },
  },
  {
    "nvim-treesitter/nvim-treesitter",
    branch = 'master',
    lazy = false,
    build = ":TSUpdate"
  }
}

-- force ให้มันไม่เช็กเวอร์ชัน
local opts = {
  performance = {
    rtp = {
      disabled_plugins = {},
    },
  },
  defaults = { lazy = false },
  install = { missing = true },
}

require("lazy").setup(plugins, opts)

-- find files
local builtin = require("telescope.builtin")
vim.keymap.set('n', '<C-p>', builtin.find_files, {})
vim.keymap.set('n', '<leader>fg', builtin.live_grep, {})

local config = require("nvim-treesitter.configs")
config.setup({
  ensure_installed = { "lua", "javascript", "python" },
  highlight = { enable = true },
  indent = { enable = true },
})

-- ตั้งค่า theme
require("catppuccin").setup()
vim.cmd.colorscheme "catppuccin"

-- key binding
-- ใช้ jk หรือ JK เพื่อออกจาก insert mode
vim.keymap.set('i', 'jk', '<Esc>')
vim.keymap.set('i', 'JK', '<Esc>')

-- ใช้ j และ k ใน normal/visual mode ให้ไปตาม visual line
vim.keymap.set({'n','v'}, 'j', 'gj')
vim.keymap.set({'n','v'}, 'k', 'gk')

-- ใช้ H และ L ใน normal/visual mode ให้กระโดดไปยัง blank lines
-- may overide some key, if so comment this two line
vim.keymap.set({'n','v'}, 'H', '{')
vim.keymap.set({'n','v'}, 'L', '}')

-- ใช้ K และ J ใน normal/visual mode เพื่อ scroll ขึ้นลง
vim.keymap.set({'n','v'}, 'K', '<C-b>')
vim.keymap.set({'n','v'}, 'J', '<C-f>')

-- ใช้ ; แทน : เพื่อเริ่มคำสั่ง
vim.keymap.set({'n','v'}, ';', ':')

-- ========================================
-- ถ้าต้องการสามารถเปิด comment สำหรับ move line ด้วย Alt+J / Alt+K
-- vim.keymap.set('n', '<A-j>', 'ddp')
-- vim.keymap.set('n', '<A-k>', 'ddkP')


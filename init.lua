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

local opts = { defaults = { lazy = false }, install = { missing = true } }

require("vim-options")
require("lazy").setup("plugins")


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

-- Optional: move line with Alt+j / Alt+k
vim.keymap.set('n', '<A-j>', 'ddp')
vim.keymap.set('n', '<A-k>', 'ddkP')


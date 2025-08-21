-- keymaps.lua
local M = {}

M.setup = function()
    local opts = { noremap = true, silent = true }

    -- Normal mode keymaps
    -- vim.api.nvim_set_keymap('n', '<leader>h', ':nohlsearch<CR>', opts)
    -- vim.api.nvim_set_keymap('n', '<leader>w', ':w<CR>', opts)

    -- Keymaps
    -- ===============================
    -- Insert mode escape
    vim.keymap.set('i', 'jk', '<Esc>')

    -- Visual/Normal mode movement
    vim.keymap.set({'n','v'}, 'j', 'gj')
    vim.keymap.set({'n','v'}, 'k', 'gk')
    vim.keymap.set({'n','v'}, 'H', '{') -- may override, comment if conflict
    vim.keymap.set({'n','v'}, 'L', '}') -- may override, comment if conflict
    vim.keymap.set({'n','v'}, 'K', '<C-b>')
    vim.keymap.set({'n','v'}, 'J', '<C-f>')
    vim.keymap.set({'n','v'}, ';', ':')

    -- Optional: move line with Alt+j / Alt+k
    vim.keymap.set('n', '<A-j>', 'ddp')
    vim.keymap.set('n', '<A-k>', 'ddkP')
    vim.keymap.set('n', '<C-v>', '<SomeOtherCommand>')
end

return M


-- Use <Esc> to exit terminal mode
vim.keymap.set('t', '<Esc>', '<C-\\><C-n>', { desc = 'Exit terminal mode' })

-- Terminal mode window navigation
vim.keymap.set('t', '<A-h>', '<C-\\><C-n><C-w>h')
vim.keymap.set('t', '<A-j>', '<C-\\><C-n><C-w>j')
vim.keymap.set('t', '<A-k>', '<C-\\><C-n><C-w>k')
vim.keymap.set('t', '<A-l>', '<C-\\><C-n><C-w>l')

-- Insert mode window navigation
vim.keymap.set('i', '<A-h>', '<Esc><C-w>h')
vim.keymap.set('i', '<A-j>', '<Esc><C-w>j')
vim.keymap.set('i', '<A-k>', '<Esc><C-w>k')
vim.keymap.set('i', '<A-l>', '<Esc><C-w>l')

-- Normal mode window navigation
vim.keymap.set('n', '<A-h>', '<C-w>h')
vim.keymap.set('n', '<A-j>', '<C-w>j')
vim.keymap.set('n', '<A-k>', '<C-w>k')
vim.keymap.set('n', '<A-l>', '<C-w>l')

-- Yank to clipboard when mouse selection is released
vim.keymap.set('v', '<LeftRelease>', '"+ygv', { desc = 'Copy mouse selection to clipboard' })

-- Tab and Shift-Tab to navigate mini autocomplete group
vim.keymap.set('i', '<tab>', [[pumvisible() ? "\<C-n>" : "\<Tab>"]], { expr = true })
vim.keymap.set('i', '<S-Tab>', [[pumvisible() ? "\<C-p>" : "\<S-Tab>"]], { expr = true })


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

local function open_float_term(cmd, title)
  local width = math.floor(vim.o.columns * 0.9)
  local height = math.floor(vim.o.lines * 0.9)
  local row = math.floor((vim.o.lines - height) / 2)
  local col = math.floor((vim.o.columns - width) / 2)

  local buf = vim.api.nvim_create_buf(false, true)
  local win = vim.api.nvim_open_win(buf, true, {
    relative = "editor",
    width = width,
    height = height,
    row = row,
    col = col,
    style = "minimal",
    border = "rounded",
    title = " " .. title .. " ",
    title_pos = "center",
  })

  vim.fn.termopen(cmd, {
    on_exit = function()
      if vim.api.nvim_win_is_valid(win) then
        vim.api.nvim_win_close(win, true)
      end
      if vim.api.nvim_buf_is_valid(buf) then
        vim.api.nvim_buf_delete(buf, { force = true })
      end
    end,
  })

  vim.cmd("startinsert")
end

vim.keymap.set("n", "<leader>gp", function()
  open_float_term("gh-dash", "gh-dash")
end, { desc = "GitHub Dash" })

vim.keymap.set("n", "<leader>ge", function()
  open_float_term("gh-enhance", "gh-enhance")
end, { desc = "GitHub Actions (gh-enhance)" })

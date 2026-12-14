
-- Set <space> as the leader key
-- NOTE: Must happen before plugins are loaded
vim.g.mapleader = ' '
vim.g.everforest_background = 'soft'

-- OPTIONS
vim.o.number = true
vim.o.relativenumber = true
vim.o.tabstop = 2
vim.o.shiftwidth = 2
vim.o.expandtab = true
vim.o.ignorecase = true
vim.o.smartcase = true
vim.o.cursorline = true
vim.o.scrolloff = 10
vim.o.list = true
vim.o.confirm = true

-- Sync clipboard between OS and Neovim after UIEnter
vim.api.nvim_create_autocmd('UIEnter', {
  callback = function()
    vim.o.clipboard = 'unnamedplus'
  end,
})

-- KEYMAPS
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

-- AUTOCOMMANDS
vim.api.nvim_create_autocmd('TextYankPost', {
  desc = 'Highlight when yanking (copying) text',
  callback = function()
    vim.hl.on_yank()
  end,
})

-- Autosave on TextChanged or InsertLeave
vim.api.nvim_create_autocmd({ 'InsertLeave', 'TextChanged' }, {
  desc = 'Auto-save modified buffers',
  callback = function()
    if vim.bo.modified and not vim.bo.readonly and vim.fn.expand('%') ~= '' and vim.bo.buftype == '' then
      vim.cmd('silent update')
    end
  end,
})

-- BUILT-IN PACKAGES
vim.cmd('packadd! nohlsearch')

-- PLUGIN MANAGEMENT (lazy.nvim)
local lazypath = vim.fn.stdpath('data') .. '/lazy/lazy.nvim'
if not (vim.uv or vim.loop).fs_stat(lazypath) then
  vim.fn.system({
    'git',
    'clone',
    '--filter=blob:none',
    'https://github.com/folke/lazy.nvim.git',
    '--branch=stable',
    lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

require('lazy').setup({
  -- Everforest colorscheme (load immediately with highest priority)
  {
    'sainnhe/everforest',
    lazy = false,
    priority = 1000,
    config = function()
      vim.cmd.colorscheme('everforest')
    end,
  },

  -- Quickstart configs for LSP
  { 'neovim/nvim-lspconfig' },

  -- Fuzzy picker (Telescope)
  {
    'nvim-telescope/telescope.nvim',
    version = '*',
    dependencies = { 'nvim-lua/plenary.nvim' },
    keys = {
      { '<C-p>', '<cmd>Telescope find_files<CR>', desc = 'Find files' },
      { '<leader>ff', '<cmd>Telescope find_files<CR>', desc = 'Find files' },
      { '<leader>fg', '<cmd>Telescope live_grep<CR>', desc = 'Search text' },
      { '<leader>fb', '<cmd>Telescope buffers<CR>', desc = 'Find open buffers' },
    },
    opts = {},
  },

  -- Autocompletion
  {
    'nvim-mini/mini.completion',
    opts = {},
  },

  -- Enhanced quickfix/loclist
  {
    'stevearc/quicker.nvim',
    opts = {},
  },

  -- Git integration
  {
    'lewis6991/gitsigns.nvim',
    opts = {},
  },
    {"nvim-treesitter/nvim-treesitter", 
    build = ":TSUpdate",
    opts = {
      ensure_installed = { "lua", "vim", "vimdoc", "python", "golang", "nix", "toml", "yml", "query", "regex", "markdown", "markdown_inline", "json", "yaml", "diff", "gitcommit", },
    }
  }
})

-- Enable Treesitter syntax highlighting for installed parsers
vim.api.nvim_create_autocmd('FileType', {
  callback = function(args)
    pcall(vim.treesitter.start, args.buf)
  end,
})

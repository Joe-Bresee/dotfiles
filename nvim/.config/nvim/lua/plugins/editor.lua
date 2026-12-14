return {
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
    opts = {
      pickers = {
        find_files = {
          hidden = true,
        },
      },
    },
  },

  -- File explorer
  {
    'nvim-neo-tree/neo-tree.nvim',
    branch = 'v3.x',
    dependencies = {
      'nvim-lua/plenary.nvim',
      'nvim-tree/nvim-web-devicons', -- recommended for icons
      'MunifTanjim/nui.nvim',
    },
    keys = {
      { '<leader>e', ':Neotree toggle<CR>', desc = 'File explorer' },
    },
    opts = {
      filesystem = {
        filtered_items = {
          hide_dotfiles = false,
          hide_gitignored = false,
        },
      },
    },
  },

  -- Enhanced quickfix/loclist
  {
    'stevearc/quicker.nvim',
    opts = {},
  },
}


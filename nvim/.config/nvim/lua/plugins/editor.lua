return {
  -- Fuzzy picker (Telescope)
  {
    'nvim-telescope/telescope.nvim',
    version = '*',
    dependencies = {
      'nvim-lua/plenary.nvim',
      'nvim-telescope/telescope-ui-select.nvim',
    },
    keys = {
      { '<C-p>', '<cmd>Telescope find_files<CR>', desc = 'Find files' },
      { '<leader>ff', '<cmd>Telescope find_files<CR>', desc = 'Find files' },
      { '<leader>fh', '<cmd>Telescope oldfiles<CR>', desc = 'Recently opened files' },
      { '<leader>fr', '<cmd>Telescope oldfiles only_cwd=true<CR>', desc = 'Frecency/MRU (cwd)' },
      { '<leader>fg', '<cmd>Telescope live_grep<CR>', desc = 'Search text' },
      { '<leader>fm', '<cmd>Telescope marks<CR>', desc = 'Jump to bookmarks' },
      { '<leader>fb', '<cmd>Telescope buffers<CR>', desc = 'Find open buffers' },
    },
    config = function()
      local telescope = require('telescope')
      telescope.setup({
        pickers = {
          find_files = {
            hidden = true,
          },
        },
        extensions = {
          ['ui-select'] = {
            require('telescope.themes').get_dropdown({}),
          },
        },
      })
      telescope.load_extension('ui-select')
    end,
  },

  -- File explorer
  {
    'nvim-neo-tree/neo-tree.nvim',
    branch = 'v3.x',
    lazy = false,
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
    init = function()
      vim.api.nvim_create_autocmd('VimEnter', {
        desc = 'Open Neo-tree on startup when opening a file or directory',
        callback = function()
          if vim.fn.argc() > 0 then
            vim.cmd('Neotree show')
          end
        end,
      })
    end,
  },

  -- Enhanced quickfix/loclist
  {
    'stevearc/quicker.nvim',
    opts = {},
  },

  -- Session management
  {
    'folke/persistence.nvim',
    event = 'BufReadPre',
    opts = {},
    keys = {
      {
        '<leader>sl',
        function()
          require('persistence').load({ last = true })
        end,
        desc = 'Open last session',
      },
    },
  },

  -- Surround text objects
  {
    'kylechui/nvim-surround',
    version = '^4.0.0',
    event = 'VeryLazy',
    opts = {},
  },

  -- Auto-closing pairs
  {
    'windwp/nvim-autopairs',
    event = 'InsertEnter',
    opts = {},
  },
}


local mason_servers = {
  'lua_ls',   -- Lua
  'vimls',    -- Vimscript
  'pyright',  -- Python
  'gopls',    -- Go
  'taplo',    -- TOML
  'yamlls',   -- YAML
  'jsonls',   -- JSON
  'marksman', -- Markdown
}

return {
  -- Mason
  {
    'williamboman/mason.nvim',
    opts = {},
  },
  {
    'williamboman/mason-lspconfig.nvim',
    dependencies = { 'williamboman/mason.nvim' },
    opts = {
      ensure_installed = mason_servers,
    },
  },

  -- Lua LSP support for Neovim config and plugins
  {
    'folke/lazydev.nvim',
    ft = 'lua',
    opts = {
      library = {
        { path = '${3rd}/luv/library', words = { 'vim%.uv' } },
      },
    },
  },

  -- Quickstart configs for LSP
  {
    'neovim/nvim-lspconfig',
    dependencies = {
      'williamboman/mason-lspconfig.nvim',
      'hrsh7th/cmp-nvim-lsp',
    },
    config = function()
      vim.lsp.config('*', {
        capabilities = require('cmp_nvim_lsp').default_capabilities(),
      })
      vim.lsp.enable(mason_servers)
      vim.lsp.enable('nil_ls') -- install `nil` via Nix (pkgs.nil) rather than Mason/cargo
      vim.keymap.set('n', 'K', vim.lsp.buf.hover, { desc = 'LSP hover' })
    end,
  },
}

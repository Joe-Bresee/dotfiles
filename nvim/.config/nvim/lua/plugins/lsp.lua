local servers = {
  'lua_ls',   -- Lua
  'vimls',    -- Vimscript
  'pyright',  -- Python
  'gopls',    -- Go
  'nil_ls',   -- Nix
  'taplo',    -- TOML
  'yamlls',   -- YAML
  'jsonls',   -- JSON
  'marksman', -- Markdown
}

return {
  -- Autocompletion
  {
    'nvim-mini/mini.completion',
    opts = {},
  },

  -- Mason
  {
    'williamboman/mason.nvim',
    opts = {},
  },
  {
    'williamboman/mason-lspconfig.nvim',
    dependencies = { 'williamboman/mason.nvim' },
    opts = {
      ensure_installed = servers,
    },
  },

  -- Quickstart configs for LSP
  {
    'neovim/nvim-lspconfig',
    dependencies = { 'williamboman/mason-lspconfig.nvim' },
    config = function()
      vim.lsp.enable(servers)
      vim.keymap.set('n', 'K', vim.lsp.buf.hover, { desc = 'LSP hover' })
    end,
  },
}

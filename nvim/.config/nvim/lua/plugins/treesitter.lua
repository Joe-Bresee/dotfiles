return {
  {
    'nvim-treesitter/nvim-treesitter',
    build = ':TSUpdate',
    opts = {
      ensure_installed = {
        'lua',
        'vim',
        'vimdoc',
        'python',
        'golang',
        'nix',
        'toml',
        'yml',
        'query',
        'regex',
        'markdown',
        'markdown_inline',
        'json',
        'yaml',
        'diff',
        'gitcommit',
      },
    },
  },
}


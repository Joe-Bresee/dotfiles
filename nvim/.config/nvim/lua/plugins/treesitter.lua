return {
  {
    'nvim-treesitter/nvim-treesitter',
    lazy = false,
    build = ':TSUpdate',
    config = function()
      local ts = require('nvim-treesitter')
      local ensure_installed = {
        'lua',
        'vim',
        'vimdoc',
        'python',
        'go',
        'nix',
        'toml',
        'query',
        'regex',
        'markdown',
        'markdown_inline',
        'json',
        'yaml',
        'diff',
        'gitcommit',
      }

      ts.setup()
      ts.install(ensure_installed)

      local available = {}
      for _, lang in ipairs(ts.get_available()) do
        available[lang] = true
      end

      local installing = {}

      vim.api.nvim_create_autocmd('FileType', {
        desc = 'Auto-install missing Treesitter parsers and enable highlighting',
        callback = function(args)
          local lang = vim.treesitter.language.get_lang(args.match) or args.match
          if not available[lang] then
            return
          end

          if pcall(vim.treesitter.start, args.buf, lang) then
            return
          end

          if installing[lang] then
            return
          end
          installing[lang] = true

          ts.install({ lang }):await(function()
            installing[lang] = nil
            vim.schedule(function()
              if vim.api.nvim_buf_is_valid(args.buf) then
                pcall(vim.treesitter.start, args.buf, lang)
              end
            end)
          end)
        end,
      })
    end,
  },
}

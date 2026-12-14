return {
  -- Everforest colorscheme (load immediately with highest priority)
  {
    'sainnhe/everforest',
    lazy = false,
    priority = 1000,
    config = function()
      vim.g.everforest_transparent_background = 2 -- to make even status bar transparent, or 1 to just make bg transparent.
      vim.cmd.colorscheme('everforest')
    end,
  },
}


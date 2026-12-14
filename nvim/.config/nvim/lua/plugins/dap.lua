return {
  {
    'mfussenegger/nvim-dap',
    dependencies = {
      'rcarriga/nvim-dap-ui',
      'nvim-neotest/nvim-nio',
      {
        'jay-babu/mason-nvim-dap.nvim',
        dependencies = { 'williamboman/mason.nvim' },
        opts = {
          ensure_installed = {
            'delve',  -- Go
            'python', -- Python (debugpy)
          },
          automatic_installation = true,
          handlers = {},
        },
      },
      'leoluz/nvim-dap-go',
      'mfussenegger/nvim-dap-python',
    },
    keys = {
      { '<leader>db', function() require('dap').toggle_breakpoint() end, desc = 'Debug: Toggle breakpoint' },
      { '<leader>dc', function() require('dap').continue() end, desc = 'Debug: Start / Continue' },
      { '<leader>di', function() require('dap').step_into() end, desc = 'Debug: Step into' },
      { '<leader>do', function() require('dap').step_over() end, desc = 'Debug: Step over' },
      { '<leader>dO', function() require('dap').step_out() end, desc = 'Debug: Step out' },
      { '<leader>dt', function() require('dap').terminate() end, desc = 'Debug: Terminate' },
      { '<leader>dr', function() require('dap').repl.open() end, desc = 'Debug: Open REPL' },
      { '<leader>du', function() require('dapui').toggle() end, desc = 'Debug: Toggle UI' },
    },
    config = function()
      local dap = require('dap')
      local dapui = require('dapui')

      dapui.setup()
      require('dap-go').setup()

      -- Use Mason's debugpy venv if installed, otherwise fall back to python3
      local debugpy_python = vim.fn.stdpath('data') .. '/mason/packages/debugpy/venv/bin/python'
      if vim.fn.executable(debugpy_python) == 1 then
        require('dap-python').setup(debugpy_python)
      else
        require('dap-python').setup('python3')
      end

      dap.listeners.before.attach.dapui_config = function()
        dapui.open()
      end
      dap.listeners.before.launch.dapui_config = function()
        dapui.open()
      end
      dap.listeners.before.event_terminated.dapui_config = function()
        dapui.close()
      end
      dap.listeners.before.event_exited.dapui_config = function()
        dapui.close()
      end
    end,
  },
}


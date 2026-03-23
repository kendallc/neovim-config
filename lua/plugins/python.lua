local function python_executable()
  local ok, venv_selector = pcall(require, "venv-selector")
  if ok and venv_selector.python then
    local python = venv_selector.python()
    if python and python ~= "" then
      return python
    end
  end

  local virtual_env = vim.env.VIRTUAL_ENV or vim.env.CONDA_PREFIX
  if virtual_env and virtual_env ~= "" then
    return virtual_env .. "/bin/python"
  end

  local python = vim.fn.exepath("python")
  if python ~= "" then
    return python
  end

  python = vim.fn.exepath("python3")
  if python ~= "" then
    return python
  end

  return "python3"
end

return {
  {
    "linux-cultist/venv-selector.nvim",
    commit = "42e8faadf9b819654f29eb1a785797a3a328f301",
    ft = "python",
    cmd = { "VenvSelect", "VenvSelectCached", "VenvSelectLog" },
    keys = {
      { "<leader>vs", "<cmd>VenvSelect<cr>", desc = "Select virtualenv" },
    },
    dependencies = {
      { "neovim/nvim-lspconfig", commit = "841c6d4139aedb8a3f2baf30cef5327371385b93" },
      { "nvim-telescope/telescope.nvim", commit = "5255aa27c422de944791318024167ad5d40aad20" },
      { "nvim-lua/plenary.nvim", commit = "b9fd5226c2f76c951fc8ed5923d85e4de065e509" },
    },
    opts = {
      options = {},
      search = {},
    },
  },
  {
    "mfussenegger/nvim-dap",
    commit = "a9d8cb68ee7184111dc66156c4a2ebabfbe01bc5",
    ft = "python",
    keys = {
      { "<F5>", function() require("dap").continue() end, desc = "Debug continue" },
      { "<F10>", function() require("dap").step_over() end, desc = "Debug step over" },
      { "<F11>", function() require("dap").step_into() end, desc = "Debug step into" },
      { "<F12>", function() require("dap").step_out() end, desc = "Debug step out" },
      { "<leader>db", function() require("dap").toggle_breakpoint() end, desc = "Toggle breakpoint" },
      {
        "<leader>dB",
        function()
          local condition = vim.fn.input("Breakpoint condition: ")
          if condition ~= "" then
            require("dap").set_breakpoint(condition)
          end
        end,
        desc = "Conditional breakpoint",
      },
    },
  },
  {
    "rcarriga/nvim-dap-ui",
    commit = "f5b6673f374626515401c5bc51b005f784a4f252",
    ft = "python",
    dependencies = {
      { "mfussenegger/nvim-dap", commit = "a9d8cb68ee7184111dc66156c4a2ebabfbe01bc5" },
      { "nvim-neotest/nvim-nio", commit = "21f5324bfac14e22ba26553caf69ec76ae8a7662" },
    },
    keys = {
      { "<leader>du", function() require("dapui").toggle() end, desc = "Toggle DAP UI" },
    },
    config = function()
      local dap = require("dap")
      local dapui = require("dapui")

      dapui.setup()

      dap.listeners.after.event_initialized["dapui_config"] = function()
        dapui.open()
      end
      dap.listeners.before.event_terminated["dapui_config"] = function()
        dapui.close()
      end
      dap.listeners.before.event_exited["dapui_config"] = function()
        dapui.close()
      end
    end,
  },
  {
    "mfussenegger/nvim-dap-python",
    commit = "1808458eba2b18f178f990e01376941a42c7f93b",
    ft = "python",
    dependencies = {
      { "mfussenegger/nvim-dap", commit = "a9d8cb68ee7184111dc66156c4a2ebabfbe01bc5" },
    },
    keys = {
      { "<leader>dt", function() require("dap-python").test_method() end, desc = "Debug test method" },
    },
    config = function()
      local dap_python = require("dap-python")
      dap_python.setup(python_executable())
    end,
  },
  {
    "nvim-neotest/neotest",
    commit = "b059824dc3c9422ccf6cfdbd7349df9f65389d39",
    ft = "python",
    dependencies = {
      { "nvim-neotest/nvim-nio", commit = "21f5324bfac14e22ba26553caf69ec76ae8a7662" },
      { "nvim-lua/plenary.nvim", commit = "b9fd5226c2f76c951fc8ed5923d85e4de065e509" },
      { "nvim-neotest/neotest-python", commit = "b0d3a861bd85689d8ed73f0590c47963a7eb1bf9" },
    },
    keys = {
      { "<leader>tt", function() require("neotest").run.run() end, desc = "Run nearest test" },
      { "<leader>tF", function() require("neotest").run.run(vim.fn.expand("%")) end, desc = "Run test file" },
      { "<leader>ts", function() require("neotest").summary.toggle() end, desc = "Toggle test summary" },
    },
    config = function()
      require("neotest").setup({
        adapters = {
          require("neotest-python")({
            dap = { justMyCode = false },
            python = python_executable,
          }),
        },
      })
    end,
  },
}

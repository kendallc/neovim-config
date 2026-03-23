return {
  {
    "maxmx03/solarized.nvim",
    commit = "c0dfe1cbfabd93b546baf5f1408f5df7e02e2050",
    priority = 1000,
    config = function()
      vim.o.background = "dark"
      require("solarized").setup({
        transparent = {
          enabled = false,
        },
        variant = "winter",
        styles = {
          enabled = true,
          comments = { italic = true },
          functions = {},
          keywords = { italic = true },
        },
      })
      vim.cmd.colorscheme("solarized")
    end,
  },
  {
    "nvim-lualine/lualine.nvim",
    commit = "47f91c416daef12db467145e16bed5bbfe00add8",
    event = "VeryLazy",
    dependencies = {
      { "nvim-tree/nvim-web-devicons", commit = "d7462543c9e366c0d196c7f67a945eaaf5d99414" },
    },
    config = function()
      require("lualine").setup({
        options = {
          theme = "solarized_dark",
          section_separators = "",
          component_separators = "",
        },
        sections = {
          lualine_a = { "mode" },
          lualine_b = { "filename" },
          lualine_c = { "branch", "diff", "diagnostics" },
          lualine_x = { "filetype" },
          lualine_y = { "progress" },
          lualine_z = { "location" },
        },
      })
    end,
  },
  {
    "lukas-reineke/indent-blankline.nvim",
    commit = "d28a3f70721c79e3c5f6693057ae929f3d9c0a03",
    event = { "BufReadPost", "BufNewFile" },
    config = function()
      require("ibl").setup({
        scope = {
          enabled = true,
          show_start = true,
          show_end = true,
        },
      })
    end,
  },
  {
    "nvim-tree/nvim-web-devicons",
    commit = "d7462543c9e366c0d196c7f67a945eaaf5d99414",
    lazy = true,
  },
  {
    "rcarriga/nvim-notify",
    commit = "8701bece920b38ea289b457f902e2ad184131a5d",
    event = "VeryLazy",
    config = function()
      vim.notify = require("notify")
      require("notify").setup({
        stages = "fade",
        timeout = 3000,
        render = "default",
        background_colour = "#002b36",
      })
    end,
  },
  {
    "folke/which-key.nvim",
    commit = "3aab2147e74890957785941f0c1ad87d0a44c15a",
    event = "VeryLazy",
    init = function()
      vim.o.timeout = true
      vim.o.timeoutlen = 300
    end,
    config = function()
      require("which-key").setup({
        preset = "modern",
        delay = 0,
      })
    end,
  },
  {
    "folke/trouble.nvim",
    commit = "bd67efe408d4816e25e8491cc5ad4088e708a69a",
    cmd = { "Trouble" },
    keys = {
      { "<leader>xx", "<cmd>Trouble diagnostics toggle<cr>", desc = "Trouble diagnostics" },
      { "<leader>xd", "<cmd>Trouble diagnostics toggle filter.buf=0<cr>", desc = "Trouble document diagnostics" },
      { "<leader>xw", "<cmd>Trouble diagnostics toggle<cr>", desc = "Trouble workspace diagnostics" },
    },
    config = function()
      require("trouble").setup({
        use_diagnostic_signs = true,
      })
    end,
  },
  {
    "akinsho/bufferline.nvim",
    commit = "655133c3b4c3e5e05ec549b9f8cc2894ac6f51b3",
    event = "VeryLazy",
    dependencies = {
      { "nvim-tree/nvim-web-devicons", commit = "d7462543c9e366c0d196c7f67a945eaaf5d99414" },
    },
    config = function()
      require("bufferline").setup({
        options = {
          diagnostics = "nvim_lsp",
          show_buffer_close_icons = false,
          show_close_icon = false,
          separator_style = "slant",
        },
      })
    end,
  },
}

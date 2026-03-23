return {
  {
    "kylechui/nvim-surround",
    commit = "61319d4bd1c5e336e197defa15bd104c51f0fb29",
    event = "VeryLazy",
    config = function()
      require("nvim-surround").setup({})
    end,
  },
  {
    "numToStr/Comment.nvim",
    commit = "e30b7f2008e52442154b66f7c519bfd2f1e32acb",
    event = "VeryLazy",
    config = function()
      require("Comment").setup({})
    end,
  },
  {
    "windwp/nvim-autopairs",
    commit = "59bce2eef357189c3305e25bc6dd2d138c1683f5",
    event = "InsertEnter",
    config = function()
      local autopairs = require("nvim-autopairs")
      autopairs.setup({
        check_ts = true,
      })
    end,
  },
  {
    "tpope/vim-repeat",
    commit = "65846025c15494983dafe5e3b46c8f88ab2e9635",
    event = "VeryLazy",
  },
  {
    "tpope/vim-unimpaired",
    commit = "db65482581a28e4ccf355be297f1864a4e66985c",
    event = "VeryLazy",
  },
  {
    "junegunn/vim-easy-align",
    commit = "9815a55dbcd817784458df7a18acacc6f82b1241",
    keys = {
      { "ga", "<Plug>(EasyAlign)", mode = { "n", "x" }, desc = "Easy align" },
    },
    init = function()
      vim.g.easy_align_delimiters = {
        ["="] = { pattern = "=" },
        [":"] = { pattern = ":" },
      }
    end,
  },
  {
    "mbbill/undotree",
    commit = "6fa6b57cda8459e1e4b2ca34df702f55242f4e4d",
    cmd = "UndotreeToggle",
    keys = {
      { "<leader>u", "<cmd>UndotreeToggle<cr>", desc = "Toggle undo tree" },
    },
    init = function()
      vim.g.undotree_SetFocusWhenToggle = 1
      vim.g.undotree_WindowLayout = 2
    end,
  },
}

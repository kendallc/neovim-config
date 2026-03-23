return {
  {
    "stevearc/aerial.nvim",
    commit = "645d108a5242ec7b378cbe643eb6d04d4223f034",
    cmd = { "AerialToggle", "AerialOpen", "AerialClose" },
    keys = {
      { "<leader>]", "<cmd>AerialToggle<cr>", desc = "Toggle outline" },
    },
    dependencies = {
      { "nvim-treesitter/nvim-treesitter", commit = "6620ae1c44dfa8623b22d0cbf873a9e8d073b849" },
      { "nvim-tree/nvim-web-devicons", commit = "d7462543c9e366c0d196c7f67a945eaaf5d99414" },
    },
    config = function()
      require("aerial").setup({
        backends = { "lsp", "treesitter", "markdown", "man" },
        layout = {
          max_width = { 40, 0.2 },
          width = 30,
          default_direction = "prefer_left",
        },
        close_automatic_events = { "unfocus", "switch_buffer" },
      })
    end,
  },
}

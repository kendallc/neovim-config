return {
  {
    "christoomey/vim-tmux-navigator",
    version = "v1.0",
    lazy = false,
    init = function()
      vim.g.tmux_navigator_no_mappings = 1
    end,
    config = function()
      local map = vim.keymap.set
      map("n", "<C-h>", "<cmd>TmuxNavigateLeft<cr>", { silent = true, desc = "Window left" })
      map("n", "<C-j>", "<cmd>TmuxNavigateDown<cr>", { silent = true, desc = "Window down" })
      map("n", "<C-k>", "<cmd>TmuxNavigateUp<cr>", { silent = true, desc = "Window up" })
      map("n", "<C-l>", "<cmd>TmuxNavigateRight<cr>", { silent = true, desc = "Window right" })
    end,
  },
}

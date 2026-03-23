local map = vim.keymap.set

map("n", "<C-h>", "<C-w>h", { desc = "Window left" })
map("n", "<C-j>", "<C-w>j", { desc = "Window down" })
map("n", "<C-k>", "<C-w>k", { desc = "Window up" })
map("n", "<C-l>", "<C-w>l", { desc = "Window right" })

map("n", "<leader><space>", function()
  require("util.whitespace").strip_trailing()
end, { desc = "Strip trailing whitespace" })
map("n", "<leader>V", "<cmd>source $MYVIMRC<cr>", { desc = "Reload Neovim config" })
map("i", "jj", "<Esc>", { desc = "Exit insert mode" })
map("v", "p", '"_dP', { desc = "Paste without yanking" })
map("c", "w!!", "%!sudo tee > /dev/null %", { desc = "Write with sudo" })

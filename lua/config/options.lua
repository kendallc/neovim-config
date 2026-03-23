local swap_dir = vim.fn.stdpath("data") .. "/swap//"
local undo_dir = vim.fn.stdpath("data") .. "/undo//"

vim.fn.mkdir(swap_dir, "p")
vim.fn.mkdir(undo_dir, "p")

vim.opt.autoindent = true
vim.opt.autoread = true
vim.opt.backupcopy = "yes"
vim.opt.clipboard = "unnamed"
vim.opt.directory = { swap_dir }
vim.opt.encoding = "utf-8"
vim.opt.expandtab = true
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.incsearch = true
vim.opt.laststatus = 2
vim.opt.list = true
vim.opt.listchars = { tab = "▸ ", trail = "▫" }
vim.opt.number = true
vim.opt.ruler = true
vim.opt.scrolloff = 3
vim.opt.shiftwidth = 4
vim.opt.softtabstop = 4
vim.opt.tabstop = 4
vim.opt.showcmd = true
vim.opt.wildignore = {
  "log/**",
  "node_modules/**",
  "target/**",
  "tmp/**",
  "*.rbc",
  "__pycache__/**",
  "*.pyc",
  ".venv/**",
}
vim.opt.mouse = "a"
vim.opt.errorbells = false
vim.opt.visualbell = true
vim.opt.cursorline = false
vim.opt.termguicolors = true
vim.opt.signcolumn = "yes"
vim.opt.updatetime = 250
vim.opt.splitright = true
vim.opt.splitbelow = true
vim.opt.undofile = true
vim.opt.undodir = undo_dir
vim.opt.swapfile = false

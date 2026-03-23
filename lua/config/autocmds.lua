local augroup = vim.api.nvim_create_augroup
local autocmd = vim.api.nvim_create_autocmd

autocmd("VimResized", {
  group = augroup("user_resize_splits", { clear = true }),
  command = "wincmd =",
})

autocmd({ "BufRead", "BufNewFile" }, {
  group = augroup("user_markdown_filetype", { clear = true }),
  pattern = "*.md",
  callback = function()
    vim.bo.filetype = "markdown"
    vim.opt_local.spell = true
  end,
})

autocmd({ "BufRead", "BufNewFile" }, {
  group = augroup("user_fdoc_filetype", { clear = true }),
  pattern = "*.fdoc",
  callback = function()
    vim.bo.filetype = "yaml"
  end,
})

autocmd("BufWritePost", {
  group = augroup("user_run_linters", { clear = true }),
  callback = function()
    local ok, lint = pcall(require, "lint")
    if ok then
      lint.try_lint()
    end
  end,
})

autocmd("BufEnter", {
  group = augroup("user_python_venv", { clear = true }),
  pattern = "*.py",
  callback = function()
    local ok, venv = pcall(require, "venv-selector")
    if ok and venv.retrieve_from_cache then
      venv.retrieve_from_cache()
    end
  end,
})

autocmd("TextYankPost", {
  group = augroup("user_highlight_yank", { clear = true }),
  callback = function()
    vim.highlight.on_yank({ higroup = "IncSearch", timeout = 150 })
  end,
})

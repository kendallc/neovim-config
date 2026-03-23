describe("core options", function()
  it("sets the expected editing defaults", function()
    assert.are.equal(true, vim.o.autoindent)
    assert.are.equal(true, vim.o.autoread)
    assert.are.equal("yes", vim.o.backupcopy)
    assert.are.equal("unnamed", vim.o.clipboard)
    assert.are.equal(true, vim.o.expandtab)
    assert.are.equal(true, vim.o.ignorecase)
    assert.are.equal(true, vim.o.smartcase)
    assert.are.equal(true, vim.o.incsearch)
    assert.are.equal(2, vim.o.laststatus)
    assert.are.equal(true, vim.o.number)
    assert.are.equal(false, vim.o.cursorline)
    assert.are.equal(4, vim.o.shiftwidth)
    assert.are.equal(4, vim.o.softtabstop)
    assert.are.equal(4, vim.o.tabstop)
    assert.are.equal("a", vim.o.mouse)
    assert.are.equal(false, vim.o.swapfile)
    assert.are.equal(true, vim.o.undofile)
    assert.are.equal(true, vim.o.termguicolors)
    assert.are.equal("yes", vim.o.signcolumn)
    assert.are.equal(250, vim.o.updatetime)
    assert.are.same({ tab = "▸ ", trail = "▫" }, vim.opt.listchars:get())
  end)

  it("creates isolated swap and undo directories", function()
    local swapdir = vim.opt.directory:get()[1]
    local undodir = vim.opt.undodir:get()[1]
    assert.is_not_nil(vim.loop.fs_stat(swapdir))
    assert.is_not_nil(vim.loop.fs_stat(undodir))
  end)
end)

describe("autocommands", function()
  local function temp_file(ext, lines)
    local path = vim.fn.tempname() .. ext
    vim.fn.writefile(lines or { "" }, path)
    return path
  end

  it("sets markdown buffers to markdown with spell checking", function()
    local path = temp_file(".md", { "# heading" })
    vim.cmd("edit " .. vim.fn.fnameescape(path))

    assert.are.equal("markdown", vim.bo.filetype)
    assert.are.equal(true, vim.wo.spell)
  end)

  it("sets fdoc buffers to yaml", function()
    local path = temp_file(".fdoc", { "key: value" })
    vim.cmd("edit " .. vim.fn.fnameescape(path))

    assert.are.equal("yaml", vim.bo.filetype)
  end)

  it("invokes a loaded lint module after writes", function()
    local called = false
    local original = package.loaded.lint
    package.loaded.lint = {
      try_lint = function()
        called = true
      end,
    }

    local path = temp_file(".txt", { "hello" })
    vim.cmd("edit " .. vim.fn.fnameescape(path))
    vim.cmd("write")

    package.loaded.lint = original
    assert.are.equal(true, called)
  end)

  it("invokes a loaded venv-selector module on Python buffers", function()
    local called = false
    local original = package.loaded["venv-selector"]
    package.loaded["venv-selector"] = {
      retrieve_from_cache = function()
        called = true
      end,
    }

    local path = temp_file(".py", { "print('hello')" })
    vim.cmd("edit " .. vim.fn.fnameescape(path))

    package.loaded["venv-selector"] = original
    assert.are.equal(true, called)
  end)
end)

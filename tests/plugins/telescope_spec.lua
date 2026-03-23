describe("Telescope integration", function()
  local plugins = require("plugins.fuzzy")
  local telescope = plugins[1]

  it("declares telescope with the expected extensions", function()
    assert.are.equal("nvim-telescope/telescope.nvim", telescope[1])

    local deps = {}
    for _, dep in ipairs(telescope.dependencies or {}) do
      deps[dep[1]] = true
    end

    assert.is_true(deps["nvim-lua/plenary.nvim"])
    assert.is_true(deps["nvim-telescope/telescope-fzf-native.nvim"])
    assert.is_true(deps["nvim-telescope/telescope-ui-select.nvim"])
    assert.is_true(deps["nvim-telescope/telescope-file-browser.nvim"])
  end)

  it("maps the expected picker shortcuts", function()
    local mapped = {}
    for _, key in ipairs(telescope.keys or {}) do
      mapped[key[1]] = key[2]
    end

    assert.are.equal("<cmd>Telescope find_files<cr>", mapped["<leader>t"])
    assert.are.equal("<cmd>Telescope buffers<cr>", mapped["<leader>b"])
    assert.are.equal("<cmd>Telescope live_grep<cr>", mapped["<leader>a"])
    assert.are.equal("<cmd>Telescope grep_string<cr>", mapped["<leader>*"])
    assert.are.equal("<cmd>Telescope help_tags<cr>", mapped["<leader>?"])
    assert.are.equal("<cmd>Telescope lsp_document_symbols<cr>", mapped["<leader>s"])
  end)
end)

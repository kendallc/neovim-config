describe("LSP integration", function()
  local plugins = require("plugins.lsp")

  local function find_plugin(repo)
    for _, plugin in ipairs(plugins) do
      if plugin[1] == repo then
        return plugin
      end
    end
  end

  it("declares the expected language tooling plugins", function()
    assert.is_not_nil(find_plugin("williamboman/mason.nvim"))
    assert.is_not_nil(find_plugin("williamboman/mason-lspconfig.nvim"))
    assert.is_not_nil(find_plugin("stevearc/conform.nvim"))
    assert.is_not_nil(find_plugin("mfussenegger/nvim-lint"))
  end)

  it("pins basedpyright and ruff_lsp through mason-lspconfig setup", function()
    local created_autocmd
    local recorded = {}
    local original_cmp = package.loaded["cmp_nvim_lsp"]
    local original_telescope = package.loaded["telescope.builtin"]
    local original = package.loaded["mason-lspconfig"]
    local original_lsp_config = vim.lsp.config
    local original_lsp_enable = vim.lsp.enable
    local original_create_autocmd = vim.api.nvim_create_autocmd

    package.loaded["cmp_nvim_lsp"] = {
      default_capabilities = function()
        return {}
      end,
    }
    package.loaded["telescope.builtin"] = {
      lsp_references = function() end,
    }
    package.loaded["mason-lspconfig"] = {
      setup = function(opts)
        recorded = opts.ensure_installed or {}
      end,
    }
    vim.lsp.config = function() end
    vim.lsp.enable = function() end
    vim.api.nvim_create_autocmd = function(_, opts)
      created_autocmd = opts.callback
      return 1
    end

    local ok, err = pcall(find_plugin("williamboman/mason-lspconfig.nvim").config)

    vim.api.nvim_create_autocmd = original_create_autocmd
    vim.lsp.config = original_lsp_config
    vim.lsp.enable = original_lsp_enable
    package.loaded["mason-lspconfig"] = original
    package.loaded["cmp_nvim_lsp"] = original_cmp
    package.loaded["telescope.builtin"] = original_telescope

    assert.is_true(ok, err)
    assert.is_true(vim.tbl_contains(recorded, "basedpyright"))
    assert.is_true(vim.tbl_contains(recorded, "ruff_lsp"))
    assert.is_function(created_autocmd)
  end)

  it("routes formatting through conform instead of LSP formatters", function()
    local conform_plugin = find_plugin("stevearc/conform.nvim")
    local called
    local original = package.loaded.conform
    package.loaded.conform = {
      setup = function() end,
      format = function(opts)
        called = opts
      end,
    }

    conform_plugin.config(nil, conform_plugin.opts)
    vim.lsp.buf.format({ async = true })

    package.loaded.conform = original

    assert.is_not_nil(called)
    assert.are.equal(false, called.lsp_fallback)
  end)

  it("exposes the format-on-save toggle on the conform plugin spec", function()
    local conform_plugin = find_plugin("stevearc/conform.nvim")
    assert.are.equal("<leader>tf", conform_plugin.keys[1][1])
  end)
end)

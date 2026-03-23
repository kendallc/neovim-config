local format_on_save = false

local function toggle_format_on_save()
  format_on_save = not format_on_save
  vim.notify(
    ("Format on save %s"):format(format_on_save and "enabled" or "disabled"),
    vim.log.levels.INFO,
    { title = "Conform" }
  )
end

local function setup_lsp_keymaps(bufnr)
  local telescope_builtin = require("telescope.builtin")
  local map = function(mode, lhs, rhs, desc)
    vim.keymap.set(mode, lhs, rhs, { buffer = bufnr, silent = true, desc = desc })
  end

  map("n", "gd", vim.lsp.buf.definition, "Go to definition")
  map("n", "gD", vim.lsp.buf.declaration, "Go to declaration")
  map("n", "gr", telescope_builtin.lsp_references, "References")
  map("n", "gi", vim.lsp.buf.implementation, "Go to implementation")
  map("n", "K", vim.lsp.buf.hover, "Hover")
  map("n", "<leader>rn", vim.lsp.buf.rename, "Rename symbol")
  map("n", "<leader>ca", vim.lsp.buf.code_action, "Code action")
  map("n", "<leader>e", vim.diagnostic.open_float, "Line diagnostics")
  map("n", "[d", vim.diagnostic.goto_prev, "Previous diagnostic")
  map("n", "]d", vim.diagnostic.goto_next, "Next diagnostic")
  map("n", "<leader>q", vim.diagnostic.setloclist, "Diagnostics to loclist")
  map("n", "<leader>F", vim.lsp.buf.format, "Format buffer")
end

local function setup_servers()
  local capabilities = require("cmp_nvim_lsp").default_capabilities()
  local servers = {
    basedpyright = {
      settings = {
        basedpyright = {
          analysis = {
            typeCheckingMode = "basic",
            autoSearchPaths = true,
            useLibraryCodeForTypes = true,
          },
        },
      },
    },
    ruff_lsp = {
      init_options = {
        settings = {
          args = {},
        },
      },
    },
    jsonls = {},
    yamlls = {},
    bashls = {},
    lua_ls = {
      settings = {
        Lua = {
          completion = {
            callSnippet = "Replace",
          },
          diagnostics = {
            globals = { "vim" },
          },
          runtime = {
            version = "LuaJIT",
          },
          workspace = {
            checkThirdParty = false,
            library = vim.api.nvim_get_runtime_file("", true),
          },
        },
      },
    },
  }

  vim.diagnostic.config({
    virtual_text = { prefix = "●" },
    signs = true,
    underline = true,
    severity_sort = true,
    float = {
      border = "rounded",
      source = "always",
    },
  })

  vim.lsp.handlers["textDocument/hover"] = vim.lsp.with(vim.lsp.handlers.hover, { border = "rounded" })
  vim.lsp.handlers["textDocument/signatureHelp"] =
    vim.lsp.with(vim.lsp.handlers.signature_help, { border = "rounded" })

  vim.api.nvim_create_autocmd("LspAttach", {
    group = vim.api.nvim_create_augroup("user_lsp_attach", { clear = true }),
    callback = function(args)
      local client = vim.lsp.get_client_by_id(args.data.client_id)
      if not client then
        return
      end

      if client.name == "basedpyright" then
        client.server_capabilities.documentFormattingProvider = false
      end

      if client.name == "ruff_lsp" then
        client.server_capabilities.hoverProvider = false
      end

      setup_lsp_keymaps(args.buf)
    end,
  })

  for server, config in pairs(servers) do
    config.capabilities = vim.tbl_deep_extend("force", capabilities, config.capabilities or {})
    vim.lsp.config(server, config)
    vim.lsp.enable(server)
  end

  return vim.tbl_keys(servers)
end

local function ensure_mason_tools()
  local packages = {
    "basedpyright",
    "ruff-lsp",
    "json-lsp",
    "yaml-language-server",
    "bash-language-server",
    "lua-language-server",
    "stylua",
    "prettier",
    "ruff",
    "debugpy",
  }

  local registry = require("mason-registry")
  for _, package_name in ipairs(packages) do
    local ok, pkg = pcall(registry.get_package, package_name)
    if ok and not pkg:is_installed() then
      pkg:install()
    end
  end
end

return {
  {
    "williamboman/mason.nvim",
    commit = "44d1e90e1f66e077268191e3ee9d2ac97cc18e65",
    cmd = { "Mason", "MasonLog", "MasonUpdate" },
    build = ":MasonUpdate",
    config = function()
      require("mason").setup()
      local ok, registry = pcall(require, "mason-registry")
      if ok then
        if registry.refresh then
          registry.refresh(ensure_mason_tools)
        else
          ensure_mason_tools()
        end
      end
    end,
  },
  {
    "williamboman/mason-lspconfig.nvim",
    commit = "a979821a975897b88493843301950c456a725982",
    event = { "BufReadPre", "BufNewFile" },
    dependencies = {
      { "williamboman/mason.nvim", commit = "44d1e90e1f66e077268191e3ee9d2ac97cc18e65" },
      { "neovim/nvim-lspconfig", commit = "841c6d4139aedb8a3f2baf30cef5327371385b93" },
      { "hrsh7th/cmp-nvim-lsp", commit = "cbc7b02bb99fae35cb42f514762b89b5126651ef" },
      { "nvim-telescope/telescope.nvim", commit = "5255aa27c422de944791318024167ad5d40aad20" },
    },
    config = function()
      local servers = setup_servers()
      require("mason-lspconfig").setup({
        ensure_installed = servers,
      })
    end,
  },
  {
    "stevearc/conform.nvim",
    commit = "086a40dc7ed8242c03be9f47fbcee68699cc2395",
    event = { "BufReadPre", "BufNewFile" },
    keys = {
      { "<leader>tf", toggle_format_on_save, desc = "Toggle format on save" },
    },
    opts = {
      formatters_by_ft = {
        python = { "ruff_fix", "ruff_format" },
        lua = { "stylua" },
        json = { "prettier" },
        yaml = { "prettier" },
        markdown = { "prettier" },
      },
      format_on_save = function(bufnr)
        if not format_on_save then
          return nil
        end
        return { timeout_ms = 500, lsp_fallback = false, bufnr = bufnr }
      end,
    },
    config = function(_, opts)
      require("conform").setup(opts)
      vim.lsp.buf.format = function(format_opts)
        require("conform").format(vim.tbl_deep_extend("force", {
          async = false,
          lsp_fallback = false,
        }, format_opts or {}))
      end
    end,
  },
  {
    "mfussenegger/nvim-lint",
    commit = "606b823a57b027502a9ae00978ebf4f5d5158098",
    event = { "BufReadPost", "BufWritePost" },
    config = function()
      local lint = require("lint")
      lint.linters_by_ft = {
        python = { "ruff" },
      }
      vim.api.nvim_create_autocmd({ "BufReadPost", "BufWritePost" }, {
        group = vim.api.nvim_create_augroup("user_nvim_lint", { clear = true }),
        callback = function()
          lint.try_lint()
        end,
      })
    end,
  },
}

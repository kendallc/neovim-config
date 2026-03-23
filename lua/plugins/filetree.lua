return {
  {
    "nvim-tree/nvim-tree.lua",
    commit = "f37ebac81164e1445c499cdd6de86e6d8e5d57e4",
    cmd = { "NvimTreeToggle", "NvimTreeFindFile" },
    keys = {
      { "<leader>d", "<cmd>NvimTreeToggle<cr>", desc = "Toggle file tree" },
      { "<leader>f", "<cmd>NvimTreeFindFile<cr>", desc = "Find file in tree" },
    },
    dependencies = {
      { "nvim-tree/nvim-web-devicons", commit = "d7462543c9e366c0d196c7f67a945eaaf5d99414" },
    },
    config = function()
      local api = require("nvim-tree.api")

      require("nvim-tree").setup({
        disable_netrw = true,
        hijack_netrw = true,
        hijack_cursor = true,
        sync_root_with_cwd = true,
        view = {
          side = "left",
          width = 30,
        },
        renderer = {
          highlight_git = true,
          icons = {
            show = {
              git = true,
            },
          },
        },
        git = {
          enable = true,
          ignore = false,
        },
        filters = {
          dotfiles = false,
        },
        update_focused_file = {
          enable = true,
          update_root = true,
        },
        on_attach = function(bufnr)
          api.config.mappings.default_on_attach(bufnr)

          local opts = function(desc)
            return { buffer = bufnr, noremap = true, silent = true, nowait = true, desc = desc }
          end

          local map = vim.keymap.set
          map("n", "<CR>", api.node.open.edit, opts("Open"))
          map("n", "v", api.node.open.vertical, opts("Open vertical split"))
          map("n", "s", api.node.open.horizontal, opts("Open horizontal split"))
          map("n", "t", api.node.open.tab, opts("Open in new tab"))
          map("n", "R", api.tree.reload, opts("Refresh"))
          map("n", "a", api.fs.create, opts("Create"))
          map("n", "d", api.fs.remove, opts("Delete"))
          map("n", "r", api.fs.rename, opts("Rename"))
          map("n", "c", api.fs.copy.node, opts("Copy"))
          map("n", "x", api.fs.cut, opts("Cut"))
          map("n", "p", api.fs.paste, opts("Paste"))
          map("n", "y", api.fs.copy.filename, opts("Copy name"))
          map("n", "Y", api.fs.copy.absolute_path, opts("Copy path"))
          map("n", "?", api.tree.toggle_help, opts("Help"))
          map("n", "H", api.tree.toggle_hidden_filter, opts("Toggle hidden files"))
        end,
      })
    end,
  },
}

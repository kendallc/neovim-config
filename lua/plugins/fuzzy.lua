return {
  {
    "nvim-telescope/telescope.nvim",
    commit = "5255aa27c422de944791318024167ad5d40aad20",
    cmd = "Telescope",
    init = function()
      vim.ui.select = function(items, opts, on_choice)
        return require("telescope").extensions["ui-select"].select(items, opts, on_choice)
      end
    end,
    keys = {
      { "<leader>t", "<cmd>Telescope find_files<cr>", desc = "Find files" },
      { "<leader>T", "<cmd>Telescope find_files hidden=true no_ignore=true<cr>", desc = "Find files (force refresh)" },
      { "<leader>b", "<cmd>Telescope buffers<cr>", desc = "Buffers" },
      { "<leader>a", "<cmd>Telescope live_grep<cr>", desc = "Live grep" },
      { "<leader>*", "<cmd>Telescope grep_string<cr>", desc = "Grep word under cursor" },
      { "<leader>?", "<cmd>Telescope help_tags<cr>", desc = "Help tags" },
      { "<leader>s", "<cmd>Telescope lsp_document_symbols<cr>", desc = "Document symbols" },
      { "<leader>fb", "<cmd>Telescope file_browser<cr>", desc = "File browser" },
    },
    dependencies = {
      { "nvim-lua/plenary.nvim", commit = "b9fd5226c2f76c951fc8ed5923d85e4de065e509" },
      { "nvim-telescope/telescope-fzf-native.nvim", commit = "6fea601bd2b694c6f2ae08a6c6fab14930c60e2c", build = "make" },
      { "nvim-telescope/telescope-ui-select.nvim", commit = "6e51d7da30bd139a6950adf2a47fda6df9fa06d2" },
      { "nvim-telescope/telescope-file-browser.nvim", commit = "3610dc7dc91f06aa98b11dca5cc30dfa98626b7e" },
      { "nvim-tree/nvim-web-devicons", commit = "d7462543c9e366c0d196c7f67a945eaaf5d99414" },
    },
    config = function()
      local telescope = require("telescope")

      telescope.setup({
        defaults = {
          find_command = {
            "fd",
            "--type",
            "f",
            "--hidden",
            "--follow",
            "--exclude",
            ".git",
            "--exclude",
            "node_modules",
            "--exclude",
            "__pycache__",
            "--exclude",
            ".venv",
          },
          vimgrep_arguments = {
            "rg",
            "--color=never",
            "--no-heading",
            "--with-filename",
            "--line-number",
            "--column",
            "--smart-case",
            "--hidden",
            "--glob",
            "!.git/",
            "--glob",
            "!node_modules/",
            "--glob",
            "!__pycache__/",
            "--glob",
            "!.venv/",
          },
          prompt_prefix = " ",
          selection_caret = " ",
          file_ignore_patterns = { "%.git/", "node_modules/", "__pycache__/", "%.venv/" },
          layout_strategy = "horizontal",
          layout_config = {
            horizontal = {
              preview_width = 0.55,
            },
          },
          sorting_strategy = "ascending",
          mappings = {
            i = {
              ["<C-u>"] = false,
              ["<C-d>"] = false,
            },
          },
        },
        pickers = {
          find_files = {
            hidden = true,
            no_ignore = false,
            find_command = {
              "fd",
              "--type",
              "f",
              "--hidden",
              "--strip-cwd-prefix",
              "--exclude",
              ".git",
            },
          },
          live_grep = {
            additional_args = function()
              return { "--hidden" }
            end,
          },
        },
        extensions = {
          ["fzf"] = {
            fuzzy = true,
            override_generic_sorter = true,
            override_file_sorter = true,
            case_mode = "smart_case",
          },
          ["ui-select"] = require("telescope.themes").get_dropdown({}),
          file_browser = {
            hijack_netrw = true,
            grouped = true,
            hidden = true,
            respect_gitignore = true,
          },
        },
      })

      telescope.load_extension("fzf")
      telescope.load_extension("ui-select")
      telescope.load_extension("file_browser")
    end,
  },
}

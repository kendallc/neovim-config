return {
  {
    "nvim-treesitter/nvim-treesitter",
    commit = "6620ae1c44dfa8623b22d0cbf873a9e8d073b849",
    lazy = false,
    build = ":TSUpdate",
    dependencies = {
      { "nvim-treesitter/nvim-treesitter-textobjects", commit = "93d60a475f0b08a8eceb99255863977d3a25f310" },
      { "andymass/vim-matchup", commit = "0fb1e6b7cea34e931a2af50b8ad565c5c4fd8f4d" },
    },
    config = function()
      vim.g.matchup_treesitter_enabled = 1
      require("nvim-treesitter").setup({
        ensure_installed = {
          "python",
          "lua",
          "vim",
          "vimdoc",
          "json",
          "yaml",
          "bash",
          "markdown",
          "toml",
          "regex",
          "diff",
        },
        auto_install = true,
        highlight = {
          enable = true,
        },
        indent = {
          enable = true,
        },
        incremental_selection = {
          enable = true,
          keymaps = {
            init_selection = "<CR>",
            node_incremental = "<CR>",
            scope_incremental = "<TAB>",
            node_decremental = "<S-TAB>",
          },
        },
        textobjects = {
          select = {
            enable = true,
            lookahead = true,
            keymaps = {
              ["af"] = "@function.outer",
              ["if"] = "@function.inner",
              ["ac"] = "@class.outer",
              ["ic"] = "@class.inner",
              ["aa"] = "@parameter.outer",
              ["ia"] = "@parameter.inner",
            },
          },
          move = {
            enable = true,
            set_jumps = true,
            goto_next_start = {
              ["]f"] = "@function.outer",
              ["]c"] = "@class.outer",
            },
            goto_previous_start = {
              ["[f"] = "@function.outer",
              ["[c"] = "@class.outer",
            },
          },
        },
      })

      vim.g.matchup_matchparen_offscreen = { method = "popup" }
    end,
  },
}

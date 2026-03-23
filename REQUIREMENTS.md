# Neovim Configuration Requirements
## Maximum Awesome for Neovim — Python-Focused, Native Lua Stack

---

## Overview

Port the Maximum Awesome Vim configuration to a modern, fully Lua-native Neovim setup.
The goal is feature parity with the existing `~/.vimrc` + `~/.vimrc.local` + `~/.vimrc.bundles`
setup, replacing every plugin with a Neovim-native equivalent, adding LSP + autocomplete,
and supporting Python development as the primary language.

**Plugin manager:** `lazy.nvim`
**Colorscheme:** Solarized (dark, matching iTerm2 setup)
**LSP language targets:** Python (primary), JSON, YAML, Bash, Markdown
**tmux integration:** seamless pane navigation and clipboard passthrough

---

## Directory Structure

```
~/.config/nvim/
├── init.lua                    # Entry point — bootstraps lazy.nvim, loads modules
├── lua/
│   ├── config/
│   │   ├── options.lua         # vim.opt settings (ported from vimrc)
│   │   ├── keymaps.lua         # All key mappings (ported from vimrc + vimrc.local)
│   │   └── autocmds.lua        # Autocommands (VimResized, filetype overrides, etc.)
│   ├── plugins/
│   │   ├── ui.lua              # Colorscheme, statusline, indent guides, icons
│   │   ├── filetree.lua        # nvim-tree
│   │   ├── fuzzy.lua           # telescope.nvim + extensions
│   │   ├── lsp.lua             # nvim-lspconfig, mason, mason-lspconfig
│   │   ├── completion.lua      # nvim-cmp + sources + LuaSnip
│   │   ├── treesitter.lua      # nvim-treesitter + textobjects
│   │   ├── git.lua             # gitsigns, vim-fugitive
│   │   ├── editing.lua         # surround, comment, autopairs, align, whitespace
│   │   ├── symbols.lua         # aerial.nvim (tagbar replacement)
│   │   ├── tmux.lua            # vim-tmux-navigator
│   │   └── python.lua          # Python-specific: DAP, virtualenv, ruff
│   └── util/
│       └── whitespace.lua      # strip_trailing() helper (ported from vimrc)
└── after/
    └── ftplugin/
        └── python.lua          # Python filetype overrides (4-space indent, etc.)
```

---

## Requirements

### 1. Bootstrap & Plugin Management

- [x] **`init.lua` bootstraps `lazy.nvim`** — auto-installs if not present (standard lazy bootstrap snippet)
- [x] Lazy loads plugin specs from `lua/plugins/*.lua` using `{ import = "plugins" }` pattern
- [x] `lazy.nvim` lockfile (`lazy-lock.json`) committed to repo for reproducible installs
- [x] All plugins specify explicit version tags or commit SHAs (no floating `main`)

**Tradeoff:** `lazy.nvim` vs `packer.nvim`
- `lazy.nvim` is the community standard as of 2024, actively maintained, supports lazy-loading by event/cmd/ft natively. `packer.nvim` is unmaintained. **Decision: lazy.nvim.**

---

### 2. Core Options (`lua/config/options.lua`)

Port all settings from `~/.vimrc` and `~/.vimrc.local`:

- [x] `vim.opt.autoindent = true`
- [x] `vim.opt.autoread = true` — reload files changed on disk
- [x] `vim.opt.backupcopy = "yes"` — crontab compatibility
- [x] `vim.opt.clipboard = "unnamed"` — system clipboard (yank/paste)
- [x] `vim.opt.directory = { vim.fn.stdpath("data") .. "/swap//" }` — no swapfiles in cwd
- [x] `vim.opt.encoding = "utf-8"`
- [x] `vim.opt.expandtab = true` — tabs to spaces
- [x] `vim.opt.ignorecase = true` — case-insensitive search
- [x] `vim.opt.smartcase = true` — case-sensitive if any caps
- [x] `vim.opt.incsearch = true` — search as you type
- [x] `vim.opt.laststatus = 2` — always show statusline
- [x] `vim.opt.list = true` — show trailing whitespace
- [x] `vim.opt.listchars = { tab = "▸ ", trail = "▫" }`
- [x] `vim.opt.number = true` — line numbers
- [x] `vim.opt.ruler = true`
- [x] `vim.opt.scrolloff = 3` — context lines above/below cursor
- [x] `vim.opt.shiftwidth = 4` — 4 spaces (Python default; overrides vimrc's 2)
- [x] `vim.opt.softtabstop = 4`
- [x] `vim.opt.tabstop = 4`
- [x] `vim.opt.showcmd = true`
- [x] `vim.opt.wildignore` = `{ "log/**", "node_modules/**", "target/**", "tmp/**", "*.rbc", "__pycache__/**", "*.pyc", ".venv/**" }`
- [x] `vim.opt.mouse = "a"` — mouse support
- [x] `vim.opt.errorbells = false`
- [x] `vim.opt.visualbell = true`
- [x] `vim.opt.cursorline = false` — from vimrc.local
- [x] `vim.opt.termguicolors = true` — required for solarized + modern colorschemes
- [x] `vim.opt.signcolumn = "yes"` — always show sign column (prevents layout shift with LSP)
- [x] `vim.opt.updatetime = 250` — faster CursorHold (used by gitsigns, LSP hover)
- [x] `vim.opt.splitright = true` / `vim.opt.splitbelow = true` — intuitive split behavior
- [x] `vim.opt.undofile = true` — persistent undo across sessions
- [x] `vim.opt.swapfile = false`

---

### 3. Key Mappings (`lua/config/keymaps.lua`)

Leader: `,` (matching vimrc `let mapleader = ','`)

#### Window Navigation (ported from vimrc)
- [x] `<C-h>` → `<C-w>h` (left pane) — also handled by vim-tmux-navigator
- [x] `<C-j>` → `<C-w>j`
- [x] `<C-k>` → `<C-w>k`
- [x] `<C-l>` → `<C-w>l`

#### File Navigation
- [x] `<leader>t` → `Telescope find_files` (replaces CtrlP)
- [x] `<leader>T` → `Telescope find_files` with cache cleared (force refresh)
- [x] `<leader>b` → `Telescope buffers` (replaces CtrlPBuffer)
- [x] `<leader>a` → `Telescope live_grep` with ripgrep (replaces `:Ag<space>`)

#### File Tree
- [x] `<leader>d` → `NvimTreeToggle` (replaces `:NERDTreeToggle`)
- [x] `<leader>f` → `NvimTreeFindFile` (replaces `:NERDTreeFind`)

#### Symbols / Outline
- [x] `<leader>]` → `AerialToggle` (replaces `:TagbarToggle`)

#### Git
- [x] `<leader>g` → toggle gitsigns line blame (replaces GitGutterToggle)

#### Editing
- [x] `<leader><space>` → strip trailing whitespace (lua port of `whitespace#strip_trailing()`)
- [x] `<leader>V` → `:source $MYVIMRC` → reload init.lua
- [x] `jj` → `<ESC>` in insert mode (from vimrc.local)
- [x] `vnoremap p "_dP` — paste without yanking overwritten selection
- [x] `cnoremap w!! %!sudo tee > /dev/null %` — sudo save

#### LSP (new)
- [x] `gd` → `vim.lsp.buf.definition()`
- [x] `gD` → `vim.lsp.buf.declaration()`
- [x] `gr` → `Telescope lsp_references`
- [x] `gi` → `vim.lsp.buf.implementation()`
- [x] `K` → `vim.lsp.buf.hover()`
- [x] `<leader>rn` → `vim.lsp.buf.rename()`
- [x] `<leader>ca` → `vim.lsp.buf.code_action()`
- [x] `<leader>e` → `vim.diagnostic.open_float()`
- [x] `[d` / `]d` → previous/next diagnostic
- [x] `<leader>q` → `vim.diagnostic.setloclist()`
- [x] `<leader>F` → format buffer (conform.nvim)

#### Auto-rebalance windows (from vimrc)
- [x] `autocmd VimResized * wincmd =`

---

### 4. Colorscheme & UI (`lua/plugins/ui.lua`)

- [x] **Solarized colorscheme** — use `maxmx03/solarized.nvim` (Lua-native, supports treesitter/LSP highlights)
  - Dark variant by default (matching vimrc.local iTerm2 preference)
  - **Tradeoff:** `altercation/vim-colors-solarized` (original, Vimscript) vs `maxmx03/solarized.nvim` (Lua-native, treesitter-aware) vs `ishan9299/nvim-solarized-lua`. **Decision: `maxmx03/solarized.nvim`** — best treesitter integration.

- [x] **Statusline** — `nvim-lualine/lualine.nvim`
  - Theme: `solarized_dark`
  - Sections: mode | filename | git branch (fugitive/gitsigns) | diagnostics | filetype | progress | location
  - **Tradeoff:** `vim-airline` (Vimscript, still works) vs `lualine.nvim` (Lua, faster, more configurable). **Decision: lualine.nvim.**

- [x] **Indent guides** — `lukas-reineke/indent-blankline.nvim` (replaces `vim-indent-guides`)
  - Show indent scope highlighting for current block

- [x] **Icons** — `nvim-tree/nvim-web-devicons` (required by nvim-tree, lualine, telescope)

- [x] **Notifications** — `rcarriga/nvim-notify` (optional, nicer vim.notify messages)

---

### 5. File Tree (`lua/plugins/filetree.lua`)

Plugin: `nvim-tree/nvim-tree.lua`

- [x] Disable netrw (required by nvim-tree)
- [x] Open on left side, width 30
- [x] Show hidden files (`.` prefixed) toggle with `H`
- [x] Git status indicators in tree
- [x] Follow current file (`update_focused_file`)
- [x] Keymaps inside tree: `<CR>` open, `v` vertical split, `s` horizontal split, `t` new tab, `R` refresh, `a` create, `d` delete, `r` rename, `c` copy, `x` cut, `p` paste, `y` copy name, `Y` copy path, `?` help

**Tradeoff:** `nvim-tree/nvim-tree.lua` vs `nvim-neo-tree/neo-tree.nvim`
- neo-tree has more features (multiple sources: filesystem, buffers, git status) but heavier.
- nvim-tree is leaner and more NERDTree-like. **Decision: nvim-tree** (closest to NERDTree UX).

---

### 6. Fuzzy Finding (`lua/plugins/fuzzy.lua`)

Plugin: `nvim-telescope/telescope.nvim` + extensions

- [x] `telescope.nvim` with `plenary.nvim` dependency
- [x] `telescope-fzf-native.nvim` extension (C fzf sorter for performance — requires `make`)
- [x] `telescope-ui-select.nvim` — replaces `vim.ui.select` (used by LSP code actions)
- [x] ripgrep as backend for `live_grep` (`rg` must be on PATH)
- [x] `fd` as backend for `find_files` (faster than find, respects .gitignore)
- [x] Default config:
  - `find_files`: hidden = true, respect .gitignore
  - `live_grep`: additional_args with `--hidden`
  - Layout: `horizontal` with preview on right for large screens
  - File ignore patterns: `.git/`, `node_modules/`, `__pycache__/`, `.venv/`
- [x] Grep string under cursor: `<leader>*` → `Telescope grep_string`
- [x] Search help tags: `<leader>?` → `Telescope help_tags`
- [x] Search LSP document symbols: `<leader>s` → `Telescope lsp_document_symbols`

**Tradeoff:** `ctrlp.vim` (still works) vs `telescope.nvim` — Telescope is the de facto Neovim standard with preview, extensibility, and LSP integration. **Decision: telescope.nvim.**

---

### 7. LSP Configuration (`lua/plugins/lsp.lua`)

#### Stack
- [x] `williamboman/mason.nvim` — LSP/linter/formatter installer (GUI: `:Mason`)
- [x] `williamboman/mason-lspconfig.nvim` — bridges mason + lspconfig
- [x] `neovim/nvim-lspconfig` — LSP client configuration

#### Language Servers to install via Mason
- [x] `pyright` or `basedpyright` — Python type checking + completion
  - **Tradeoff:** `pyright` (Microsoft, widely used) vs `basedpyright` (stricter, community fork) vs `pylsp`. **Decision: `basedpyright`** — stricter type checking, actively maintained.
- [x] `ruff-lsp` — Python linting + formatting via Ruff (replaces syntastic for Python)
- [x] `jsonls` — JSON with schema support
- [x] `yamlls` — YAML with schema support
- [x] `bashls` — Bash/shell scripts
- [x] `lua_ls` — Lua (for editing neovim config itself)

#### LSP Behavior
- [x] On attach: set buffer-local keymaps (see §3 keymaps)
- [x] Diagnostic display: virtual text inline, signs in signcolumn, underline errors
- [x] `vim.diagnostic.config({ severity_sort = true, float = { border = "rounded" } })`
- [x] Hover and signature help with rounded borders
- [x] Disable LSP formatting for `pyright` (use ruff/conform instead)

#### Formatting (`stevearc/conform.nvim`)
- [x] Python: `ruff format` + `ruff check --fix` (isort equivalent built in)
- [x] Lua: `stylua`
- [x] JSON/YAML: `prettier`
- [x] Format on save: optional, toggle with `<leader>tf`
- [x] `<leader>F` → manual format

**Tradeoff:** `null-ls` (archived) vs `conform.nvim` + `nvim-lint` — null-ls is archived, conform is the maintained successor. **Decision: conform.nvim for formatting, nvim-lint for linting.**

#### Linting (`mfussenegger/nvim-lint`)
- [x] Python: `ruff` linter
- [x] Run on `BufWritePost` and `BufReadPost`

---

### 8. Completion (`lua/plugins/completion.lua`)

Plugin: `hrsh7th/nvim-cmp`

#### Sources (in priority order)
- [x] `nvim-cmp` — completion engine
- [x] `cmp-nvim-lsp` — LSP completions
- [x] `cmp-buffer` — words in current buffer
- [x] `cmp-path` — filesystem paths
- [x] `cmp-cmdline` — command line completion
- [x] `LuaSnip` + `cmp_luasnip` — snippet engine + cmp source
- [x] `friendly-snippets` — snippet collection (Python, etc.)

#### Behavior
- [x] `<Tab>` / `<S-Tab>` — navigate completion menu (or jump snippet placeholders)
- [x] `<C-n>` / `<C-p>` — next/prev item
- [x] `<CR>` — confirm selection
- [x] `<C-Space>` — trigger completion manually
- [x] `<C-e>` — close completion menu
- [x] Ghost text (preview) for current completion item

**Tradeoff:** `nvim-cmp` vs `blink.cmp` (newer, Rust-based, faster)
- `blink.cmp` is emerging but still maturing. `nvim-cmp` has the largest ecosystem.
**Decision: nvim-cmp** for stability, with option to migrate to blink.cmp later.

---

### 9. Treesitter (`lua/plugins/treesitter.lua`)

Plugin: `nvim-treesitter/nvim-treesitter`

- [x] Auto-install parsers for: `python`, `lua`, `vim`, `vimdoc`, `json`, `yaml`, `bash`, `markdown`, `toml`, `regex`, `diff`
- [x] Enable: `highlight`, `indent`, `incremental_selection`
- [x] `nvim-treesitter/nvim-treesitter-textobjects` — text objects:
  - `af` / `if` → around/inside function
  - `ac` / `ic` → around/inside class
  - `aa` / `ia` → around/inside parameter
  - `[f` / `]f` → jump to prev/next function start
  - `[c` / `]c` → jump to prev/next class start
- [x] Replaces `vim-indentobject` and `matchit.zip` (matchup via treesitter)
- [x] `andymass/vim-matchup` with treesitter integration (extends `%` matching)

---

### 10. Git Integration (`lua/plugins/git.lua`)

- [x] `tpope/vim-fugitive` — Git commands (`:Git`, `:Gdiff`, `:Gblame`, `:GBrowse`)
  - Kept as-is: fugitive is still the gold standard, works in Neovim
- [x] `lewis6991/gitsigns.nvim` — replaces `vim-gitgutter`
  - Inline blame (toggle with `<leader>g`)
  - Hunk navigation: `]h` / `[h`
  - Stage hunk: `<leader>hs`
  - Reset hunk: `<leader>hr`
  - Preview hunk: `<leader>hp`
  - Stage buffer: `<leader>hS`
  - Signs in signcolumn: `+` added, `~` changed, `-` deleted

---

### 11. Editing Plugins (`lua/plugins/editing.lua`)

- [x] **`kylechui/nvim-surround`** — replaces `vim-surround`
  - `ys{motion}{char}` add surround, `ds{char}` delete, `cs{old}{new}` change
- [x] **`numToStr/Comment.nvim`** — replaces `vim-commentary`
  - `gcc` toggle line comment, `gc{motion}` comment motion, `gbc` block comment
  - Note: Neovim 0.10+ has `gc` built-in via `vim.keymap`; Comment.nvim adds treesitter context-aware commenting
- [x] **`windwp/nvim-autopairs`** — auto-close brackets/quotes
  - Integrated with nvim-cmp (confirm autopairs on `<CR>`)
- [x] **`tpope/vim-repeat`** — make plugin actions repeatable with `.` (still works in Neovim)
- [x] **`tpope/vim-unimpaired`** — `[b`/`]b` buffer nav, `[q`/`]q` quickfix, `[e`/`]e` move lines, etc.
- [x] **`junegunn/vim-easy-align`** — replaces `vim-scripts/Align`
  - `ga` + motion + char to align (e.g., `gaip=` align paragraph on `=`)
  - Keymaps: `ga` in normal/visual mode → `<Plug>(EasyAlign)`
- [x] **Trailing whitespace** — `lua/util/whitespace.lua` implements `strip_trailing()`, bound to `<leader><space>`
- [x] **`mbbill/undotree`** — visual undo history (new addition, not in Maximum Awesome)
  - `<leader>u` → `UndotreeToggle`

---

### 12. Symbols / Outline (`lua/plugins/symbols.lua`)

Plugin: `stevearc/aerial.nvim` (replaces Tagbar)

- [x] Tagbar-style side panel with functions/classes/methods
- [x] Works with LSP and treesitter backends
- [x] `<leader>]` → `AerialToggle`
- [x] Navigate symbols with `<CR>`, close with `q`
- [x] Shows Python class hierarchy, methods, module-level functions

**Tradeoff:** `aerial.nvim` vs `hedyhli/outline.nvim` vs `preservim/tagbar`
- Tagbar requires ctags, is Vimscript. Aerial uses LSP/treesitter, is Lua-native, faster.
- outline.nvim is also good but aerial has better Python class support. **Decision: aerial.nvim.**

---

### 13. tmux Integration (`lua/plugins/tmux.lua`)

- [x] **`christoomey/vim-tmux-navigator`** — seamless `<C-h/j/k/l>` navigation between Neovim splits and tmux panes
  - Still Vimscript but widely used and maintained
  - Requires corresponding tmux config (see §16)
- [x] **tmux clipboard passthrough** — ensure `clipboard=unnamed` works inside tmux
  - Neovim uses OSC52 by default in recent versions; verify with `set -s set-clipboard on` in tmux.conf
- [x] **Cursor shape in tmux** — Neovim handles this natively (unlike Vim which needed manual `t_SI`/`t_EI`)

**Tradeoff:** `vim-tmux-navigator` (Vimscript, proven) vs `numToStr/Navigator.nvim` (Lua-native)
- Navigator.nvim is Lua but requires more manual tmux config. vim-tmux-navigator has the tmux plugin that handles the other side automatically. **Decision: vim-tmux-navigator.**

---

### 14. Python-Specific Configuration (`lua/plugins/python.lua`, `after/ftplugin/python.lua`)

#### Filetype Settings (`after/ftplugin/python.lua`)
- [x] `vim.opt_local.shiftwidth = 4`
- [x] `vim.opt_local.softtabstop = 4`
- [x] `vim.opt_local.tabstop = 4`
- [x] `vim.opt_local.expandtab = true`
- [x] `vim.opt_local.textwidth = 88` — Black/ruff line length
- [x] `vim.opt_local.colorcolumn = "88"` — visual line length guide
- [x] `vim.opt_local.spell = false`

#### Virtual Environment Detection
- [x] `linux-cultist/venv-selector.nvim` — auto-detect `.venv`, `venv`, Poetry envs
  - `<leader>vs` → open venv selector
  - Auto-activates on entering a Python project
  - Passes selected venv to pyright and ruff

#### Debugging (`nvim-dap`)
- [x] `mfussenegger/nvim-dap` — Debug Adapter Protocol client
- [x] `mfussenegger/nvim-dap-python` — Python debug adapter (uses `debugpy`)
- [x] `rcarriga/nvim-dap-ui` — UI for DAP (breakpoints, variables, call stack)
- [x] `nvim-neotest/nvim-nio` — async IO library (required by dap-ui)
- [x] Keymaps:
  - `<F5>` → continue / start debug
  - `<F10>` → step over
  - `<F11>` → step into
  - `<F12>` → step out
  - `<leader>db` → toggle breakpoint
  - `<leader>dB` → conditional breakpoint
  - `<leader>du` → toggle DAP UI
  - `<leader>dt` → run test method under cursor (dap-python)

#### Testing (optional, recommended)
- [x] `nvim-neotest/neotest` + `nvim-neotest/neotest-python`
  - [x] `<leader>tt` → run test under cursor
  - [ ] `<leader>tf` → run test file
  - [x] `<leader>ts` → toggle test summary panel

---

### 15. Autocommands (`lua/config/autocmds.lua`)

- [x] `VimResized` → `wincmd =` (auto-rebalance splits, from vimrc)
- [x] `BufRead,BufNewFile *.md` → `set filetype=markdown`, `set spell`
- [x] `BufRead,BufNewFile *.fdoc` → `set filetype=yaml`
- [x] `BufWritePost` → run `nvim-lint` linters
- [x] `BufEnter` Python files → trigger venv-selector check
- [x] `TextYankPost` → highlight yanked text briefly (`vim.highlight.on_yank`)

---

### 16. tmux Configuration (`tmux.conf`)

Port from `~/.tmux.conf` (maximum-awesome) with modern updates:

- [x] Prefix: `C-a`
- [x] `base-index = 1`
- [x] `mode-keys vi`
- [x] Mouse: `set -g mouse on`
- [x] `default-terminal`: `tmux-256color` (upgrade from `screen-256color`)
- [x] `set -sa terminal-overrides ",*256col*:Tc"` — true color support
- [x] `set -s set-clipboard on` — OSC52 clipboard passthrough (Neovim clipboard in tmux)
- [x] Vim-like splits: `v` horizontal, `s` vertical (preserving current bindings)
- [x] vim-tmux-navigator smart pane switching (enable the commented-out stanzas):
  ```
  bind -n C-h run "(tmux display-message -p '#{pane_current_command}' | grep -iqE '(^|\/)n?vim$' && tmux send-keys C-h) || tmux select-pane -L"
  ```
  (update regex to include `nvim`)
- [x] Copy mode: `v` begin selection, `y` copy to clipboard via `pbcopy`
- [x] Status bar: solarized-dark (preserve existing colors)
- [x] `set-option -g repeat-time 0`
- [x] `set-option -g assume-paste-time 0`
- [x] Source `~/.tmux.conf.local` at end

---

### 17. Additional Quality-of-Life Plugins

- [x] **`folke/which-key.nvim`** — shows keybinding hints after pressing leader
  - Register all `<leader>` mappings with descriptions
- [x] **`folke/trouble.nvim`** — better diagnostics list (`:TroubleToggle`)
  - `<leader>xx` → toggle trouble
  - `<leader>xd` → document diagnostics
  - `<leader>xw` → workspace diagnostics
- [x] **`nvim-telescope/telescope-file-browser.nvim`** — telescope-based file browser (optional alternative to nvim-tree for quick navigation)
- [x] **`akinsho/bufferline.nvim`** — tab-like buffer bar at top (optional)
  - **Tradeoff:** adds visual noise but useful with many open buffers. Toggle via config.

---

## Data Models / Configuration Schemas

### Plugin Spec (lazy.nvim format)
```lua
-- lua/plugins/example.lua
return {
  {
    "plugin/name",
    version = "v1.2.3",          -- pinned version
    event = "BufReadPre",         -- lazy load trigger
    ft = { "python" },            -- filetype trigger
    cmd = { "SomeCommand" },      -- command trigger
    keys = { { "<leader>x", ... } },
    dependencies = { "other/plugin" },
    opts = { ... },               -- passed to plugin.setup()
    config = function(_, opts)    -- custom setup
      require("plugin").setup(opts)
    end,
  }
}
```

### LSP On-Attach Pattern
```lua
-- Applied per-buffer when LSP attaches
local on_attach = function(client, bufnr)
  -- disable formatting for pyright (use conform instead)
  if client.name == "basedpyright" then
    client.server_capabilities.documentFormattingProvider = false
  end
  -- set buffer keymaps
  local map = function(mode, lhs, rhs, desc)
    vim.keymap.set(mode, lhs, rhs, { buffer = bufnr, desc = desc })
  end
  map("n", "gd", vim.lsp.buf.definition, "Go to definition")
  -- ... etc
end
```

### Conform Formatter Config
```lua
-- lua/plugins/lsp.lua (conform section)
require("conform").setup({
  formatters_by_ft = {
    python = { "ruff_format", "ruff_fix" },
    lua    = { "stylua" },
    json   = { "prettier" },
    yaml   = { "prettier" },
  },
  format_on_save = false,  -- toggle with <leader>tf
})
```

### Diagnostic Config
```lua
vim.diagnostic.config({
  virtual_text  = { prefix = "●" },
  signs         = true,
  underline     = true,
  severity_sort = true,
  float = {
    border = "rounded",
    source = "always",
  },
})
```

---

## TDD Approach

Since this is a configuration repo (not application code), "tests" verify that the config
loads correctly, plugins initialize without errors, and keymaps are registered.

### Testing Tools
- [x] **`nvim-lua/plenary.nvim`** — includes `plenary.test_harness` and `busted`-style test runner
- [x] Test runner: `nvim --headless -c "PlenaryBustedDirectory tests/ {minimal_init = 'tests/minimal_init.lua'}"` (can be run in CI)

### Test Files Structure
```
tests/
├── minimal_init.lua        # Minimal neovim init for test environment
├── config/
│   ├── options_spec.lua    # Verify vim.opt values are set correctly
│   └── keymaps_spec.lua    # Verify keymaps are registered
├── plugins/
│   ├── lsp_spec.lua        # Verify LSP servers attach to Python files
│   ├── telescope_spec.lua  # Verify telescope pickers open without error
│   └── nvimtree_spec.lua   # Verify nvim-tree opens/closes
└── util/
    └── whitespace_spec.lua # Verify strip_trailing() removes trailing spaces
```

### Test Scenarios (TDD order — write tests first, then implement)

#### Phase 1: Core options
- [x] Test: `vim.o.expandtab == true`
- [x] Test: `vim.o.shiftwidth == 4`
- [x] Test: `vim.o.clipboard == "unnamed"`
- [x] Test: `vim.o.number == true`
- [x] Test: `vim.o.cursorline == false`

#### Phase 2: Keymaps
- [x] Test: `<leader>` is `,`
- [x] Test: `<leader>t` is mapped
- [x] Test: `<leader>d` is mapped
- [x] Test: `jj` maps to `<ESC>` in insert mode
- [x] Test: `<C-h>` is mapped to window left

#### Phase 3: Plugins load without error
- [x] Test: `require("nvim-tree")` loads
- [x] Test: `require("telescope")` loads
- [x] Test: `require("lualine")` loads
- [x] Test: `require("nvim-treesitter")` loads
- [x] Test: `require("conform")` loads

#### Phase 4: LSP integration
- [x] Test: `basedpyright` is registered as a configured server
- [ ] Test: Opening a `.py` file triggers LSP attach (integration test)
- [x] Test: `vim.lsp.buf.format` uses conform, not LSP formatter

#### Phase 5: Utility functions
- [x] Test: `whitespace.strip_trailing()` removes `"hello   "` trailing spaces
- [x] Test: `whitespace.strip_trailing()` does not modify `"hello"`

### CI (GitHub Actions / local pre-commit)
```yaml
# .github/workflows/test.yml
- name: Run neovim config tests
  run: |
    nvim --headless \
      -c "PlenaryBustedDirectory tests/ {minimal_init = 'tests/minimal_init.lua'}" \
      -c "qa"
```

---

## Implementation Checklist (Phased)

### Phase 1: Foundation
- [x] Create `~/.config/nvim/init.lua` with lazy.nvim bootstrap
- [x] Implement `lua/config/options.lua`
- [x] Implement `lua/config/keymaps.lua` (non-plugin keymaps only)
- [x] Implement `lua/config/autocmds.lua`
- [x] Write and pass Phase 1 + Phase 2 tests

### Phase 2: UI & Navigation
- [x] `lua/plugins/ui.lua` — solarized, lualine, indent-blankline, devicons
- [x] `lua/plugins/filetree.lua` — nvim-tree
- [x] `lua/plugins/fuzzy.lua` — telescope
- [x] `lua/plugins/tmux.lua` — vim-tmux-navigator
- [x] Update `~/.tmux.conf` with Neovim-aware navigator regex + true color
- [x] Write and pass Phase 3 plugin load tests

### Phase 3: LSP + Completion
- [x] `lua/plugins/lsp.lua` — mason, lspconfig, conform, nvim-lint
- [x] `lua/plugins/completion.lua` — nvim-cmp, LuaSnip, friendly-snippets
- [x] `after/ftplugin/python.lua`
- [ ] Write and pass Phase 4 LSP tests

### Phase 4: Editing & Git
- [x] `lua/plugins/editing.lua` — surround, comment, autopairs, repeat, unimpaired, easy-align
- [x] `lua/plugins/git.lua` — gitsigns, fugitive
- [x] `lua/plugins/symbols.lua` — aerial
- [x] `lua/util/whitespace.lua`
- [x] Write and pass Phase 5 utility tests

### Phase 5: Python Tooling
- [x] `lua/plugins/python.lua` — venv-selector, nvim-dap, nvim-dap-python, dap-ui, neotest
- [ ] Install debugpy in target virtualenvs

### Phase 6: Polish
- [x] `which-key.nvim` — register all leader mappings with descriptions
- [x] `trouble.nvim` — diagnostics panel
- [x] `lazy-lock.json` — commit lockfile
- [x] README with install instructions

---

## Tradeoffs Summary

| Decision | Chosen | Alternative | Reason |
|---|---|---|---|
| Plugin manager | `lazy.nvim` | `packer.nvim` | packer unmaintained |
| File tree | `nvim-tree` | `neo-tree` | closer to NERDTree UX |
| Fuzzy finder | `telescope.nvim` | `fzf-lua` | ecosystem, LSP integration |
| Colorscheme | `solarized.nvim` | `vim-colors-solarized` | treesitter-aware |
| Statusline | `lualine.nvim` | `vim-airline` | Lua, faster |
| Python LSP | `basedpyright` | `pyright`, `pylsp` | stricter typing |
| Formatter | `conform.nvim` | `null-ls` | null-ls archived |
| Completion | `nvim-cmp` | `blink.cmp` | ecosystem maturity |
| Symbols | `aerial.nvim` | `outline.nvim`, `tagbar` | LSP+treesitter native |
| Comments | `Comment.nvim` | built-in `gc` (nvim 0.10+) | treesitter context awareness |
| Surround | `nvim-surround` | `vim-surround` | Lua-native, treesitter |
| tmux nav | `vim-tmux-navigator` | `Navigator.nvim` | proven, tmux plugin ecosystem |
| Snippets | `LuaSnip` | `vim-snipmate` | Lua, actively maintained |
| Linting | `nvim-lint` + ruff | `syntastic` | LSP-native, async |

---

## Prerequisites / Dependencies

- [ ] Neovim >= 0.9.0 (0.10+ recommended for built-in features)
- [ ] `git` — for lazy.nvim and plugin installs
- [ ] `ripgrep` (`rg`) — telescope live_grep backend
- [ ] `fd` — telescope find_files backend
- [ ] `node` >= 16 — required by some LSP servers (jsonls, yamlls)
- [ ] `python3` + `pip` — for basedpyright, ruff, debugpy installs via Mason
- [ ] `make` — for telescope-fzf-native compilation
- [ ] `stylua` — Lua formatter (install via Mason or `brew install stylua`)
- [ ] tmux >= 2.4 — for copy-mode vi keybindings
- [ ] A Nerd Font — for devicons (e.g., JetBrains Mono Nerd Font in iTerm2)

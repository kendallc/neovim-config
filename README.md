# Neovim Config

This repository contains a Lua-native Neovim configuration focused on Python development.
It uses `lazy.nvim` for plugin management, a Solarized dark color scheme, Treesitter,
LSP/completion, and tmux-aware window navigation.

## Install

This config targets Neovim `0.11+`.
It uses the Neovim `0.11` LSP API (`vim.lsp.config` and `vim.lsp.enable`), and the
Python virtualenv workflow in this repo also expects that version floor.

### Option 1: Use as `~/.config/nvim`

```bash
git clone <repo-url> ~/.config/nvim
nvim
```

### Option 2: Keep a separate app name

```bash
git clone <repo-url> ~/.config/neovim-config
NVIM_APPNAME=neovim-config nvim
```

On first launch, `lazy.nvim` will install plugins using the committed `lazy-lock.json`.
After a buffer opens, Mason will also install LSP servers, formatters, linters, and
`debugpy` into your user profile under `~/.local/share/nvim/mason`. The first real
startup can take a minute while that finishes.
If you use tmux, copy or source `tmux.conf` from this repo in your tmux setup so pane
navigation and clipboard behavior match the Neovim config. The provided tmux clipboard
binding uses `pbcopy`, so non-macOS users should swap that command for their platform.

Example launch from this checkout:

```bash
NVIM_APPNAME=neovim-config nvim
```

## Running

If you installed this repo as `~/.config/nvim`, start it with:

```bash
nvim
```

If you installed it under a separate app name, start it with:

```bash
NVIM_APPNAME=neovim-config nvim
```

Recommended external tools:

- `git`
- `rg`
- `fd`
- `node`
- `python3`
- `make`
- `tmux`
- a Nerd Font

## Updating

```bash
cd ~/.config/nvim
git pull
nvim --headless "+Lazy! sync" "+qa"
```

If you use the separate app-name layout, run:

```bash
cd ~/.config/neovim-config
git pull
NVIM_APPNAME=neovim-config nvim --headless "+Lazy! sync" "+qa"
```

## Layout

- `init.lua` bootstraps `lazy.nvim` and loads the config modules.
- `lua/config/` contains core options, keymaps, and autocmds.
- `lua/plugins/` contains the lazy.nvim specs split by feature area.
- `lua/util/` contains small reusable helpers.
- `after/ftplugin/` contains filetype-specific overrides.
- `tests/` contains a headless Plenary-based test harness.

## Testing

Run tests with:

```bash
nvim --headless -u tests/minimal_init.lua \
  -c "PlenaryBustedDirectory tests/ {minimal_init = 'tests/minimal_init.lua'}" \
  -c "qa"
```

Additional smoke check used during implementation:

```bash
NVIM_APPNAME=neovim-config nvim --headless \
  "+lua require('lazy').load({ plugins = { 'telescope.nvim', 'nvim-tree.lua', 'lualine.nvim', 'nvim-treesitter', 'conform.nvim' } })" \
  "+lua assert(require('telescope')); assert(require('nvim-tree')); assert(require('lualine')); assert(require('nvim-treesitter')); assert(require('conform'))" \
  "+qa"
```

## Notes

- `lazy-lock.json` is committed for reproducible installs.
- The repo keeps `<leader>tf` for format-on-save toggling; Python test-file execution is on `<leader>tF` to avoid colliding with that mapping.

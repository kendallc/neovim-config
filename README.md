# Neovim Config

This repository contains a Lua-native Neovim configuration focused on Python development.
It uses `lazy.nvim` for plugin management, a Solarized dark color scheme, Treesitter,
LSP/completion, and tmux-aware window navigation.

## Install

Current plugin versions in this repo expect Neovim `0.11+`.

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

On first launch, `lazy.nvim` will install plugins and write `lazy-lock.json`.
If you use tmux, copy or source `tmux.conf` from this repo in your tmux setup so pane
navigation and clipboard behavior match the Neovim config.

Example launch from this checkout:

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
git pull
nvim --headless "+Lazy! sync" "+qa"
```

If you use the separate app-name layout, run:

```bash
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

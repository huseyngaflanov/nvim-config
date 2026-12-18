# Neovim config

Personal Neovim setup on top of [LazyVim](https://www.lazyvim.org). Requires
Neovim ≥ 0.11, git, a Nerd Font, and a C compiler for treesitter parsers.

## Install

```sh
mv ~/.config/nvim ~/.config/nvim.old 2>/dev/null   # keep any existing config
git clone https://github.com/huseyngaflanov/nvim-config.git ~/.config/nvim
nvim   # lazy.nvim installs plugins, Mason installs language servers
```

### On Omarchy

Omarchy's theme switcher replaces `lua/plugins/theme.lua` with a symlink to the
current system theme. Tell git to ignore that local change:

```sh
git -C ~/.config/nvim update-index --skip-worktree lua/plugins/theme.lua
```

Then re-select your theme once from the Omarchy menu so the symlink is created.

`lua/plugins/omarchy.lua` detects Omarchy and enables its themes and live
reloading automatically.

## Layout

| Path | What it holds |
| --- | --- |
| `init.lua` | Entry point; loads `config/lazy.lua` |
| `lua/config/lazy.lua` | lazy.nvim bootstrap and plugin manager settings |
| `lua/config/options.lua` | Editor options that differ from LazyVim's defaults |
| `lua/config/keymaps.lua` | Extra keymaps |
| `lua/config/autocmds.lua` | Extra autocommands |
| `lua/config/transparency.lua` | See-through backgrounds, reapplied on every colorscheme change |
| `lua/config/remote_clipboard.lua` | Linux clipboard over SSH / tmux / Wayland |
| `lua/plugins/theme.lua` | Colorscheme (tokyonight night) |
| `lua/plugins/ui.lua` | Status line, notifications, scrolling |
| `lua/plugins/coding.lua` | Completion (blink.cmp), tag auto-close |
| `lua/plugins/editor.lua` | File tree (neo-tree) |
| `lua/plugins/cursor-trail.lua` | Animated cursor trail and its presets |
| `lua/plugins/lsp.lua` | Language servers not covered by an extra |
| `lua/plugins/omarchy.lua` | Omarchy theme switching; inert elsewhere |
| `lazyvim.json` | Enabled LazyVim extras (manage with `:LazyExtras`) |
| `lazy-lock.json` | Pinned plugin versions |

## Choices worth knowing

- **3-space indent** by default; `.editorconfig` and filetype rules win.
- **No format on save.** `<leader>cf` formats, `<leader>uf` toggles autoformat.
- **Absolute line numbers**, 8 lines of scroll context.
- **Transparent background** so the terminal shows through. Disable with
  `vim.g.transparent = false` in `options.lua`.
- **Languages** via LazyVim extras: Python (basedpyright + ruff), TypeScript
  (vtsls), JSON, YAML, C/C++ (clangd); plus bash, HTML and CSS servers.

## Cursor trail

A smear follows the cursor as it moves ([smear-cursor.nvim](https://github.com/sphamba/smear-cursor.nvim)).

- `:CursorTrail <name>` tries a preset live (Tab completes); `:CursorTrail` alone cycles.
- `:SmearCursorToggle` turns it on and off.
- Make a preset permanent by changing `default` at the top of `lua/plugins/cursor-trail.lua`.
- Presets: `comet` (default), `subtle`, `long`, `bouncy`, `sparkle`, `fire`, `glide`. Add your own to the `presets` table.
- If the trail shows boxes or gaps, set `legacy_symbols = false` in the same file.

## Keymaps added

| Keys | Mode | Action |
| --- | --- | --- |
| `jk` / `kj` | insert | Back to normal mode |
| `<leader>e` | normal | Toggle file tree |
| `<leader>E` | normal | Reveal current file in tree |
| `h` / `l` | file tree | Collapse / open |

Everything else is LazyVim's: press `<space>` and wait for which-key, or see
<https://www.lazyvim.org/keymaps>.

## Maintenance

- `:Lazy` — update plugins (`U`), then commit `lazy-lock.json`.
- `:Mason` — language servers, formatters, linters.
- `:LazyExtras` — enable language support and features.
- `:checkhealth` — diagnose problems.
- `stylua .` (or `~/.local/share/nvim/mason/bin/stylua .`) — format this repo.

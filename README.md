# nvim-config

A minimal Neovim setup: file explorer on the right, file and text search, and source control. Everything else gets added one piece at a time.

- **Neovim:** 0.12+
- **Leader key:** `<Space>`
- **Plugins:** lazy.nvim (bootstraps itself), telescope, neo-tree, gitsigns, diffview, treesitter, catppuccin

## Requirements

```bash
brew install neovim ripgrep fd
npm install -g tree-sitter-cli
brew install --cask font-jetbrains-mono-nerd-font   # then select it in your terminal
```

## Install

```bash
mv ~/.config/nvim ~/.config/nvim.bak 2>/dev/null
git clone https://github.com/falcondpr/nvim-config ~/.config/nvim
nvim
```

Plugins install and treesitter parsers compile on first launch. Wait for it to finish, then restart.

To try it without touching your current config, clone into `~/.config/nvim-simple` and run `NVIM_APPNAME=nvim-simple nvim`.

## Keymaps

### Search

| Key | Action |
|---|---|
| `<leader>ff` / `Ctrl-p` | Find files |
| `<leader>fg` | Search text in the project |
| `<leader>fb` | Open buffers |
| `<leader>fr` | Recent files |

Inside a picker: `Ctrl-n` / `Ctrl-p` to move, `Enter` to open, `Esc` to close.

### Explorer (right side)

| Key | Action |
|---|---|
| `<leader>e` | Toggle explorer |
| `<leader>E` | Reveal current file |
| `Enter` | Open file / expand folder |
| `a` / `d` / `r` | Create / delete / rename |
| `c` / `x` / `p` | Copy / cut / paste |
| `H` | Toggle hidden files |
| `Ctrl-w h` | Back to the editor |
| `q` | Close |

### Source control

| Key | Action |
|---|---|
| `<leader>gg` | Flat list of modified files with diff preview |
| `<leader>gt` | Source control tree panel (right side) |
| `<leader>gd` | Side-by-side diff of uncommitted changes (diffview) |
| `<leader>gh` | History of the current file |
| `<leader>gq` | Close the diff view |

In the `<leader>gg` list: type to filter, `Enter` opens the file, `Tab` stages / unstages.

In the `<leader>gt` panel: `ga` stage file, `gu` unstage, `A` stage all, `gr` discard changes, `gc` commit, `gp` push, `gg` commit and push.

In the editor (gitsigns):

| Key | Action |
|---|---|
| `]c` / `[c` | Next / previous change |
| `<leader>gp` | Preview change |
| `<leader>gr` | Reset change |
| `<leader>gb` | Blame line |

### General

| Key | Action |
|---|---|
| `Ctrl-s` | Save |
| `Esc` | Clear search highlight |
| `Shift-l` / `Shift-h` | Next / previous buffer |
| `<leader>bd` / `:bd` | Close buffer, keep the layout |

## Structure

```
init.lua              leader key and module loading
lua/options.lua       editor options
lua/keymaps.lua       general keymaps
lua/lazy-setup.lua    lazy.nvim bootstrap
lua/plugins/*.lua     one file per plugin
```

To add a plugin, create a file in `lua/plugins/` that returns its spec.

## Performance

The source control tree panel runs `git status` without `--ignored` (a `before_git_status` hook in `lua/plugins/neo-tree.lua`). With neo-tree's default, a monorepo with a large `node_modules` took about 2 s to open it.

## Not included

To be added one at a time, when needed:

1. LSP (`vim.lsp.config` and `vim.lsp.enable`, servers installed with brew or npm)
2. Completion (Neovim 0.12 ships native `vim.lsp.completion`)
3. Format on save (conform and Biome)
4. Statusline, buffer tabs, integrated terminal

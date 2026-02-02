# 🚀 Neovim Pro Configuration

A professional-grade Neovim configuration optimized for **Full Stack (Web & Mobile)**, **ML/DL**, and **Web3** development.

![Neovim](https://img.shields.io/badge/NeoVim-%2357A143.svg?&style=for-the-badge&logo=neovim&logoColor=white)
![Lua](https://img.shields.io/badge/lua-%232C2D72.svg?style=for-the-badge&logo=lua&logoColor=white)

## ✨ Features

- 🔮 **True Transparency** - Catppuccin Mocha with transparent backgrounds
- ⚡ **Autosave** - Debounced auto-save after 1 second of inactivity
- 🤖 **GitHub Copilot** - Full AI assistance with Chat integration
- 🧭 **Fast Navigation** - Telescope + Harpoon + Neo-tree + Flash
- 🛠️ **LSP Ready** - TypeScript, Python, Solidity, Rust, and more
- 📝 **Modern Completion** - Blink.cmp with snippets and Copilot
- 🎨 **Beautiful UI** - Lualine, Bufferline, Noice, and Alpha dashboard
- 🚀 **Performance** - Aggressive lazy loading for fast startup

## 📁 Structure

```
~/.config/nvim/
├── init.lua                    # Entry point
├── lazy-lock.json              # Plugin lockfile
├── stylua.toml                 # Lua formatter config
└── lua/
    ├── config/
    │   ├── lazy.lua            # Plugin manager setup
    │   ├── options.lua         # Editor options
    │   ├── keymaps.lua         # Keybindings
    │   └── autocmds.lua        # Auto commands
    └── plugins/
        ├── ui.lua              # Theme + UI
        ├── navigation.lua      # File navigation
        ├── lsp.lua             # LSP + formatting
        ├── editor.lua          # Editor enhancements
        ├── copilot.lua         # AI assistance
        └── completion.lua      # Completion engine
```

## 🛠️ Language Support

| Language | LSP Server | Formatter | Linter |
|----------|-----------|-----------|--------|
| TypeScript/React | `ts_ls` | Prettier | ESLint |
| Python | `pyright` | Black, Ruff | Flake8 |
| Solidity | `solidity_ls` | forge fmt | - |
| Rust | `rust-analyzer` | rustfmt | - |
| Lua | `lua_ls` | stylua | - |
| Tailwind CSS | `tailwindcss` | Prettier | - |
| HTML/CSS | `html`, `cssls` | Prettier | - |
| JSON | `jsonls` | Prettier | - |

---

## ⌨️ Keyboard Shortcuts

> **Leader key**: `Space`

### 📂 File Navigation

| Shortcut | Action |
|----------|--------|
| `<leader>ff` | Find files (Telescope) |
| `<leader>fg` | Live grep (search in files) |
| `<leader>fb` | Find buffers |
| `<leader>fr` | Recent files |
| `<leader>fh` | Help tags |
| `<leader>fc` | Commands |
| `<leader>fk` | Keymaps |
| `<leader>fs` | Document symbols |
| `<leader>fS` | Workspace symbols |
| `<leader>fd` | Diagnostics |
| `<leader>fp` | Find plugin files |
| `<leader>/` | Fuzzy find in current buffer |
| `<leader><space>` | Find files |

### 🎯 Harpoon (Quick File Switching)

| Shortcut | Action |
|----------|--------|
| `<leader>a` | Add file to Harpoon |
| `<leader>h` | Open Harpoon menu |
| `<leader>1` | Jump to Harpoon file 1 |
| `<leader>2` | Jump to Harpoon file 2 |
| `<leader>3` | Jump to Harpoon file 3 |
| `<leader>4` | Jump to Harpoon file 4 |
| `<leader>5` | Jump to Harpoon file 5 |
| `Ctrl+Shift+P` | Previous Harpoon file |
| `Ctrl+Shift+N` | Next Harpoon file |

### 📁 File Explorer (Neo-tree)

| Shortcut | Action |
|----------|--------|
| `<leader>e` | Toggle file explorer |
| `<leader>E` | Reveal current file in explorer |

### ⚡ Flash (Quick Motion)

| Shortcut | Action |
|----------|--------|
| `s` | Flash jump |
| `S` | Flash Treesitter |
| `r` (operator mode) | Remote Flash |
| `R` (operator/visual) | Treesitter Search |
| `Ctrl+s` (cmdline) | Toggle Flash Search |

### 🔧 LSP

| Shortcut | Action |
|----------|--------|
| `gd` | Go to definition |
| `gr` | Go to references |
| `gi` | Go to implementation |
| `gt` | Go to type definition |
| `K` | Hover documentation |
| `<leader>ca` | Code action |
| `<leader>rn` | Rename symbol |
| `<leader>cf` | Format document |
| `[d` | Previous diagnostic |
| `]d` | Next diagnostic |
| `<leader>e` | Show diagnostic float |

### 🐛 Diagnostics (Trouble)

| Shortcut | Action |
|----------|--------|
| `<leader>xx` | Toggle diagnostics |
| `<leader>xX` | Buffer diagnostics |
| `<leader>xs` | Symbols |
| `<leader>xl` | LSP definitions/references |
| `<leader>xL` | Location list |
| `<leader>xQ` | Quickfix list |
| `<leader>xt` | Todo comments |
| `<leader>ft` | Find todos (Telescope) |
| `]t` | Next todo comment |
| `[t` | Previous todo comment |

### 🤖 GitHub Copilot

| Shortcut | Action |
|----------|--------|
| `Alt+l` | Accept suggestion |
| `Alt+w` | Accept word |
| `Alt+e` | Accept line |
| `Alt+]` | Next suggestion |
| `Alt+[` | Previous suggestion |
| `Ctrl+]` | Dismiss suggestion |
| `Alt+Enter` | Open Copilot panel |

### 💬 Copilot Chat

| Shortcut | Action |
|----------|--------|
| `<leader>cc` | Toggle Copilot Chat |
| `<leader>cq` | Quick chat (with prompt) |
| `<leader>ce` | Explain code |
| `<leader>cr` | Review code |
| `<leader>cx` | Fix code |
| `<leader>co` | Optimize code |
| `<leader>cd` | Add documentation |
| `<leader>ct` | Generate tests |
| `<leader>cR` | Refactor code |
| `<leader>cD` | Copilot debug info |
| `<leader>cX` | Reset chat |

### 📝 Completion (Blink.cmp)

| Shortcut | Action |
|----------|--------|
| `Tab` | Select next / Snippet forward |
| `Shift+Tab` | Select prev / Snippet backward |
| `Enter` | Accept completion |
| `Ctrl+Space` | Show/toggle documentation |
| `Ctrl+e` | Hide completion |
| `Ctrl+n` | Next item |
| `Ctrl+p` | Previous item |
| `Ctrl+b` | Scroll docs up |
| `Ctrl+f` | Scroll docs down |

### 🔀 Git

| Shortcut | Action |
|----------|--------|
| `<leader>gg` | Open LazyGit |
| `<leader>gf` | Git files |
| `<leader>gc` | Git commits |
| `<leader>gb` | Git branches |
| `<leader>gs` | Git status |
| `]c` | Next hunk |
| `[c` | Previous hunk |
| `<leader>hs` | Stage hunk |
| `<leader>hr` | Reset hunk |
| `<leader>hS` | Stage buffer |
| `<leader>hu` | Undo stage hunk |
| `<leader>hR` | Reset buffer |
| `<leader>hp` | Preview hunk |
| `<leader>hb` | Blame line |
| `<leader>hd` | Diff this |
| `<leader>hD` | Diff this ~ |
| `ih` (visual/operator) | Select hunk |

### 🖥️ Terminal

| Shortcut | Action |
|----------|--------|
| `Ctrl+\` | Toggle terminal |
| `<leader>tt` | Toggle terminal |
| `<leader>tf` | Float terminal |
| `<leader>th` | Horizontal terminal |
| `<leader>tv` | Vertical terminal |
| `Esc Esc` (in terminal) | Exit terminal mode |

### 📑 Buffers

| Shortcut | Action |
|----------|--------|
| `Shift+h` | Previous buffer |
| `Shift+l` | Next buffer |
| `<leader>bd` | Delete buffer |
| `<leader>bD` | Delete all buffers |

### 🪟 Windows

| Shortcut | Action |
|----------|--------|
| `Ctrl+h` | Go to left window |
| `Ctrl+j` | Go to lower window |
| `Ctrl+k` | Go to upper window |
| `Ctrl+l` | Go to right window |
| `Ctrl+Up` | Increase window height |
| `Ctrl+Down` | Decrease window height |
| `Ctrl+Left` | Decrease window width |
| `Ctrl+Right` | Increase window width |

### ✏️ Editing

| Shortcut | Action |
|----------|--------|
| `jk` or `jj` | Escape insert mode |
| `<leader>w` | Save file |
| `<leader>q` | Quit |
| `<leader>Q` | Quit all (force) |
| `Esc` | Clear search highlight |
| `Alt+j` | Move line down |
| `Alt+k` | Move line up |
| `<` (visual) | Indent left (reselect) |
| `>` (visual) | Indent right (reselect) |
| `<leader>d` | Delete without yank |
| `<leader>p` (visual) | Paste without yank |
| `<leader>j` | Duplicate line below |
| `Ctrl+a` | Select all |
| `Ctrl+d` | Scroll down + center |
| `Ctrl+u` | Scroll up + center |
| `n` | Next search + center |
| `N` | Prev search + center |

### 💬 Comments (Mini.comment)

| Shortcut | Action |
|----------|--------|
| `gc` | Toggle comment (motion) |
| `gcc` | Toggle comment line |
| `gc` (visual) | Toggle comment selection |

### 🔄 Surround (Mini.surround)

| Shortcut | Action |
|----------|--------|
| `gsa` | Add surrounding |
| `gsd` | Delete surrounding |
| `gsr` | Replace surrounding |
| `gsf` | Find surrounding |
| `gsF` | Find surrounding (left) |
| `gsh` | Highlight surrounding |
| `gsn` | Update n_lines |

### 📦 Session

| Shortcut | Action |
|----------|--------|
| `<leader>qs` | Restore session |
| `<leader>ql` | Restore last session |
| `<leader>qd` | Don't save session |

### 🐍 Python

| Shortcut | Action |
|----------|--------|
| `<leader>cv` | Select Python venv |

### 🔔 Notifications

| Shortcut | Action |
|----------|--------|
| `<leader>un` | Dismiss notifications |

---

## 🚀 Getting Started

### Prerequisites

- Neovim >= 0.9.0
- Git
- Node.js (for LSP servers)
- Python 3 (for Python development)
- A [Nerd Font](https://www.nerdfonts.com/) (for icons)
- ripgrep (`rg`) for Telescope live grep
- fd (optional, for faster file finding)

### Installation

1. **Backup existing config:**
   ```bash
   mv ~/.config/nvim ~/.config/nvim.backup
   mv ~/.local/share/nvim ~/.local/share/nvim.backup
   ```

2. **Clone/copy this config to `~/.config/nvim`**

3. **Launch Neovim:**
   ```bash
   nvim
   ```
   Plugins will auto-install on first launch.

4. **Install LSP servers:**
   ```
   :Mason
   ```

5. **Authenticate Copilot:**
   ```
   :Copilot auth
   ```

### Transparency

For transparency to work, your terminal must support it:

- **Alacritty**: Set `window.opacity` in config
- **Kitty**: Set `background_opacity` in config
- **WezTerm**: Set `window_background_opacity` in config

---

## 🔧 Customization

### Change Theme Flavor

Edit `lua/plugins/ui.lua`:
```lua
flavour = "mocha", -- latte, frappe, macchiato, mocha
```

### Disable Transparency

Edit `lua/plugins/ui.lua`:
```lua
transparent_background = false,
```

### Add More LSP Servers

Edit `lua/plugins/lsp.lua` and add to the `ensure_installed` list in Mason config.

### Add Custom Snippets

Create snippets in `~/.config/nvim/snippets/` following VSCode snippet format.

---

## 🐛 Troubleshooting

### Plugins Not Loading

```bash
:Lazy sync
```

### LSP Not Working

```bash
:LspInfo
:Mason
```

### Reset Everything

```bash
rm -rf ~/.local/share/nvim
rm -rf ~/.local/state/nvim
rm -rf ~/.cache/nvim
rm ~/.config/nvim/lazy-lock.json
nvim
```

### Check Health

```bash
:checkhealth
```

---

## 📝 License

MIT License - Feel free to use and modify!

---

<p align="center">
  Made with ❤️ for developers who love Neovim
</p>

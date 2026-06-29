# AstroVim Configuration

Personal [AstroVim v5](https://github.com/AstroNvim/AstroNvim) setup with Kitty terminal, optimized for web development (TypeScript, Python, CSS/Tailwind) and AI-assisted coding.

## Features

- **AstroVim v5** with lazy.nvim plugin manager
- **Language support** — TypeScript/JavaScript, HTML/CSS/Tailwind, Python
- **LSP** — ts_ls, pyright, tailwindcss, yaml, json, dockerfile, stylelint, lua_ls
- **Formatters** — prettier (JS/TS), black + isort (Python), stylua (Lua)
- **AI tools** — [Avante.nvim](https://github.com/yetone/avante.nvim) (Claude), [GitHub Copilot](https://github.com/zbirenbaum/copilot.lua), [Claude Code](https://github.com/greggh/claude-code.nvim)
- **Completion** — blink.cmp with Copilot source
- **Theme** — astrodark with JetBrains Mono Nerd Font
- **Kitty terminal** — matching color scheme, powerline tabs

## Requirements

- Ubuntu 22.04+ or Debian 12+ (the install script uses `apt`)
- `sudo` access
- Internet connection

## Quick Install

```bash
git clone https://github.com/YOUR_USERNAME/astrovim-config.git ~/astrovim-config
cd ~/astrovim-config
chmod +x install.sh scripts/*.sh
./install.sh
```

The script will:
1. Install system dependencies (`ripgrep`, `fd`, `node`, `python3`, `make`, …)
2. Install Neovim (latest stable via PPA)
3. Install Kitty terminal
4. Download and install JetBrains Mono Nerd Font
5. Back up any existing `~/.config/nvim` and `~/.config/kitty`
6. Install these configs to the correct locations
7. Run a headless plugin sync (`Lazy sync`)

## Post-install

| Task | Command |
|---|---|
| Check LSP / formatter status | `:Mason` |
| Set up GitHub Copilot | `:Copilot setup` |
| Use Avante (Claude AI) | Set `ANTHROPIC_API_KEY` env var, then `<leader>aa` |
| Open Claude Code panel | `<leader>cc` or `Ctrl+,` |
| Update plugins | `:Lazy update` |

## Project Layout

```
.
├── install.sh              # Main installer
├── scripts/
│   ├── install-deps.sh     # System packages, Neovim, Kitty
│   └── install-fonts.sh    # JetBrainsMono Nerd Font
└── config/
    ├── nvim/               # AstroVim user config → ~/.config/nvim
    │   ├── init.lua
    │   └── lua/
    │       ├── lazy_setup.lua
    │       ├── community.lua
    │       ├── polish.lua
    │       └── plugins/
    │           ├── astrocore.lua
    │           ├── astrolsp.lua
    │           ├── astroui.lua
    │           ├── avante.lua      # Claude AI assistant
    │           ├── blink.lua       # Completion + Copilot source
    │           ├── claude-code.lua # Claude Code CLI integration
    │           ├── copilot.lua     # GitHub Copilot
    │           ├── markdown.lua    # nvim 0.12 workarounds
    │           ├── mason.lua       # LSP / formatter auto-install
    │           ├── none-ls.lua
    │           ├── treesitter.lua
    │           └── user.lua
    └── kitty/
        └── kitty.conf      # Kitty terminal → ~/.config/kitty
```

## Key Bindings

| Key | Action |
|---|---|
| `<leader>aa` | Ask Claude (Avante) |
| `<leader>ae` | Edit with Claude (Avante) |
| `<leader>cc` | Toggle Claude Code panel |
| `<leader>cr` | Continue Claude Code conversation |
| `<C-,>` | Toggle Claude Code (terminal mode) |
| `<Tab>` | Accept completion / Copilot suggestion |
| `<M-]>` / `<M-[>` | Next / previous Copilot suggestion |

## Manual Install (step by step)

If you prefer not to run the installer:

```bash
# 1. Install deps
bash scripts/install-deps.sh

# 2. Install font
bash scripts/install-fonts.sh

# 3. Back up existing configs (optional)
cp -r ~/.config/nvim ~/.config/nvim.bak

# 4. Copy configs
cp -r config/nvim ~/.config/nvim
mkdir -p ~/.config/kitty
cp config/kitty/kitty.conf ~/.config/kitty/

# 5. Sync plugins
nvim --headless "+Lazy! sync" +qa
```

#!/usr/bin/env bash
set -euo pipefail

# ---------------------------------------------------------------------------
# AstroVim + Kitty installer for Ubuntu / Debian
# ---------------------------------------------------------------------------

GREEN='\033[0;32m'; YELLOW='\033[1;33m'; CYAN='\033[0;36m'; RED='\033[0;31m'; BOLD='\033[1m'; NC='\033[0m'
info()    { echo -e "${GREEN}[INFO]${NC}  $*"; }
warn()    { echo -e "${YELLOW}[WARN]${NC}  $*"; }
section() { echo -e "\n${BOLD}${CYAN}==> $*${NC}"; }
error()   { echo -e "${RED}[ERROR]${NC} $*" >&2; exit 1; }

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BACKUP_DIR="$HOME/.config-backup-$(date +%Y%m%d-%H%M%S)"

# ---------------------------------------------------------------------------
# Guard: Ubuntu / Debian only
# ---------------------------------------------------------------------------
if ! command -v apt-get &>/dev/null; then
  error "This installer requires apt (Ubuntu / Debian). Aborting."
fi

# ---------------------------------------------------------------------------
# 1. Dependencies + Neovim + Kitty
# ---------------------------------------------------------------------------
section "Installing system dependencies, Neovim, and Kitty"
bash "$SCRIPT_DIR/scripts/install-deps.sh"

# Make sure ~/.local/bin is on PATH for the rest of this script
export PATH="$HOME/.local/bin:$PATH"

# ---------------------------------------------------------------------------
# 2. JetBrainsMono Nerd Font
# ---------------------------------------------------------------------------
section "Installing JetBrainsMono Nerd Font"
bash "$SCRIPT_DIR/scripts/install-fonts.sh"

# ---------------------------------------------------------------------------
# 3. Backup existing configs
# ---------------------------------------------------------------------------
section "Backing up existing configurations"

backup_if_exists() {
  local src="$1"
  if [[ -e "$src" ]]; then
    mkdir -p "$BACKUP_DIR"
    cp -r "$src" "$BACKUP_DIR/"
    warn "Backed up $src  →  $BACKUP_DIR/$(basename "$src")"
  fi
}

backup_if_exists "$HOME/.config/nvim"
backup_if_exists "$HOME/.config/kitty"

# ---------------------------------------------------------------------------
# 4. Install Neovim config
# ---------------------------------------------------------------------------
section "Installing AstroVim configuration"

rm -rf "$HOME/.config/nvim"
cp -r "$SCRIPT_DIR/config/nvim" "$HOME/.config/nvim"
info "Neovim config installed at ~/.config/nvim"

# ---------------------------------------------------------------------------
# 5. Install Kitty config
# ---------------------------------------------------------------------------
section "Installing Kitty configuration"

mkdir -p "$HOME/.config/kitty"
cp "$SCRIPT_DIR/config/kitty/kitty.conf" "$HOME/.config/kitty/kitty.conf"
info "Kitty config installed at ~/.config/kitty/kitty.conf"

# ---------------------------------------------------------------------------
# 6. First launch: sync AstroVim plugins headlessly
# ---------------------------------------------------------------------------
section "Syncing AstroVim plugins (this may take a minute or two)"

if command -v nvim &>/dev/null; then
  nvim --headless "+Lazy! sync" +qa && info "Plugins synced." || warn "Plugin sync exited non-zero — open nvim manually to finish."
else
  warn "nvim not found on PATH. Open a new terminal and run: nvim"
fi

# ---------------------------------------------------------------------------
# Done
# ---------------------------------------------------------------------------
echo ""
echo -e "${BOLD}${GREEN}Installation complete!${NC}"
echo ""
echo -e "  • Open ${BOLD}Kitty${NC} and run ${BOLD}nvim${NC} to verify everything works."
echo -e "  • Run ${BOLD}:Mason${NC} inside Neovim to check LSP / formatter status."
if [[ -d "$BACKUP_DIR" ]]; then
  echo -e "  • Your old config was backed up to ${BOLD}$BACKUP_DIR${NC}"
fi
echo ""
echo -e "  ${YELLOW}Note:${NC} GitHub Copilot requires ${BOLD}:Copilot setup${NC} on first use."
echo -e "  ${YELLOW}Note:${NC} Avante (Claude) requires ${BOLD}ANTHROPIC_API_KEY${NC} in your environment."
echo ""

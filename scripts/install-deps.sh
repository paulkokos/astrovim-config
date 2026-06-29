#!/usr/bin/env bash
set -euo pipefail

GREEN='\033[0;32m'; YELLOW='\033[1;33m'; RED='\033[0;31m'; NC='\033[0m'
info()  { echo -e "${GREEN}[INFO]${NC}  $*"; }
warn()  { echo -e "${YELLOW}[WARN]${NC}  $*"; }
error() { echo -e "${RED}[ERROR]${NC} $*" >&2; exit 1; }

# --- System packages ---
info "Updating apt and installing base dependencies..."
sudo apt-get update -qq
sudo apt-get install -y \
  git curl wget unzip tar \
  build-essential cmake gettext \
  python3 python3-pip python3-venv \
  ripgrep fd-find \
  xclip xsel \
  fzf \
  luarocks \
  software-properties-common

# fd-find installs as 'fdfind'; create alias
if ! command -v fd &>/dev/null && command -v fdfind &>/dev/null; then
  info "Linking fdfind → fd..."
  mkdir -p "$HOME/.local/bin"
  ln -sf "$(command -v fdfind)" "$HOME/.local/bin/fd"
  export PATH="$HOME/.local/bin:$PATH"
fi

# --- Node.js (via NodeSource, v22 LTS) ---
if ! command -v node &>/dev/null; then
  info "Installing Node.js 22 LTS..."
  curl -fsSL https://deb.nodesource.com/setup_22.x | sudo -E bash -
  sudo apt-get install -y nodejs
else
  NODE_VER=$(node --version)
  info "Node.js already installed: $NODE_VER"
fi

# --- Neovim (via official PPA, latest stable) ---
if ! command -v nvim &>/dev/null; then
  info "Installing Neovim (stable PPA)..."
  sudo add-apt-repository -y ppa:neovim-ppa/stable
  sudo apt-get update -qq
  sudo apt-get install -y neovim
else
  NVIM_VER=$(nvim --version | head -1)
  info "Neovim already installed: $NVIM_VER"
fi

# --- Kitty terminal ---
if ! command -v kitty &>/dev/null; then
  info "Installing Kitty terminal..."
  curl -L https://sw.kovidgoyal.net/kitty/installer.sh | sh /dev/stdin
  # Add kitty to PATH if installed to ~/.local/kitty.app
  if [[ -f "$HOME/.local/kitty.app/bin/kitty" ]]; then
    mkdir -p "$HOME/.local/bin"
    ln -sf "$HOME/.local/kitty.app/bin/kitty" "$HOME/.local/bin/kitty"
    ln -sf "$HOME/.local/kitty.app/bin/kitten" "$HOME/.local/bin/kitten"
    # Desktop integration
    cp "$HOME/.local/kitty.app/share/applications/kitty.desktop" "$HOME/.local/share/applications/" 2>/dev/null || true
    sed -i "s|Icon=kitty|Icon=$HOME/.local/kitty.app/share/icons/hicolor/256x256/apps/kitty.png|g" \
      "$HOME/.local/share/applications/kitty.desktop" 2>/dev/null || true
    export PATH="$HOME/.local/bin:$PATH"
  fi
else
  info "Kitty already installed: $(kitty --version 2>/dev/null | head -1)"
fi

# --- make (for avante.nvim build) ---
sudo apt-get install -y make

info "All dependencies installed successfully."

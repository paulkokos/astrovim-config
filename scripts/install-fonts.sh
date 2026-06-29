#!/usr/bin/env bash
set -euo pipefail

GREEN='\033[0;32m'; YELLOW='\033[1;33m'; NC='\033[0m'
info() { echo -e "${GREEN}[INFO]${NC}  $*"; }
warn() { echo -e "${YELLOW}[WARN]${NC}  $*"; }

FONT_NAME="JetBrainsMono"
FONTS_DIR="$HOME/.local/share/fonts"
NERD_FONTS_RELEASE="v3.2.1"
DOWNLOAD_URL="https://github.com/ryanoasis/nerd-fonts/releases/download/${NERD_FONTS_RELEASE}/${FONT_NAME}.tar.xz"

# Check if already installed
if fc-list | grep -qi "JetBrainsMono Nerd"; then
  warn "JetBrainsMono Nerd Font already installed. Skipping."
  exit 0
fi

info "Downloading JetBrainsMono Nerd Font ${NERD_FONTS_RELEASE}..."
TMP_DIR=$(mktemp -d)
trap 'rm -rf "$TMP_DIR"' EXIT

curl -fsSL "$DOWNLOAD_URL" -o "$TMP_DIR/${FONT_NAME}.tar.xz"

info "Extracting font..."
mkdir -p "$TMP_DIR/extracted"
tar -xJf "$TMP_DIR/${FONT_NAME}.tar.xz" -C "$TMP_DIR/extracted"

info "Installing to $FONTS_DIR..."
mkdir -p "$FONTS_DIR"
cp "$TMP_DIR/extracted/"*.ttf "$FONTS_DIR/" 2>/dev/null || true
cp "$TMP_DIR/extracted/"*.otf "$FONTS_DIR/" 2>/dev/null || true

info "Refreshing font cache..."
fc-cache -fv "$FONTS_DIR" >/dev/null

if fc-list | grep -qi "JetBrainsMono Nerd"; then
  info "JetBrainsMono Nerd Font installed successfully."
else
  echo "Font install may have failed. Check $FONTS_DIR" >&2
  exit 1
fi

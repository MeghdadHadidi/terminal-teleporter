#!/bin/bash
#
# Terminal Teleporter Installer
#

set -e

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
INSTALL_DIR="/usr/local/bin"
BINARY_NAME="terminal-teleporter"

# Colors
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m'

echo -e "${BLUE}"
echo "╔════════════════════════════════════════╗"
echo "║     Terminal Teleporter Installer      ║"
echo "╚════════════════════════════════════════╝"
echo -e "${NC}"

# Check for required dependencies
echo -e "${BLUE}Checking dependencies...${NC}"

missing_deps=()

if ! command -v cloudflared &> /dev/null; then
  missing_deps+=("cloudflared")
fi

if ! command -v ttyd &> /dev/null; then
  missing_deps+=("ttyd")
fi

if ! command -v tmux &> /dev/null; then
  echo -e "${YELLOW}[WARN]${NC} tmux not found - sessions won't persist across browser reconnects"
  echo "       Install with: brew install tmux"
fi

if [[ ${#missing_deps[@]} -gt 0 ]]; then
  echo -e "${RED}[ERROR]${NC} Missing required dependencies: ${missing_deps[*]}"
  echo ""
  echo "Install with:"
  echo "  brew install ${missing_deps[*]}"
  echo ""
  exit 1
fi

echo -e "${GREEN}[OK]${NC} All required dependencies found"

# Install binary
echo ""
echo -e "${BLUE}Installing terminal-teleporter to $INSTALL_DIR...${NC}"

if [[ -w "$INSTALL_DIR" ]]; then
  cp "$REPO_DIR/bin/$BINARY_NAME" "$INSTALL_DIR/$BINARY_NAME"
else
  echo "Requires sudo to install to $INSTALL_DIR"
  sudo cp "$REPO_DIR/bin/$BINARY_NAME" "$INSTALL_DIR/$BINARY_NAME"
fi

chmod +x "$INSTALL_DIR/$BINARY_NAME"

echo -e "${GREEN}[OK]${NC} Installed to $INSTALL_DIR/$BINARY_NAME"

# Verify installation
echo ""
echo -e "${BLUE}Verifying installation...${NC}"

if command -v terminal-teleporter &> /dev/null; then
  echo -e "${GREEN}[OK]${NC} terminal-teleporter is available in PATH"
else
  echo -e "${YELLOW}[WARN]${NC} terminal-teleporter not found in PATH"
  echo "       You may need to add $INSTALL_DIR to your PATH"
fi

echo ""
echo -e "${GREEN}╔════════════════════════════════════════╗${NC}"
echo -e "${GREEN}║     Installation Complete!             ║${NC}"
echo -e "${GREEN}╚════════════════════════════════════════╝${NC}"
echo ""
echo "Next steps:"
echo "  1. Authenticate cloudflared: cloudflared tunnel login"
echo "  2. Run: terminal-teleporter"
echo "  3. Follow the setup prompts"
echo ""
echo "For help: terminal-teleporter --help"
echo ""

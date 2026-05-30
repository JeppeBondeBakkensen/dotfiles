#!/usr/bin/env bash
set -euo pipefail

DOTFILES_DIR="${DOTFILES_DIR:-$HOME/dotfiles}"
INSTALL_TARGET="${1:-all}"

step() {
  printf '\n==> %s\n' "$1"
}

usage() {
  cat <<EOF
Usage: ./install.sh [target]

Targets:
  all       Install all Brewfile groups, link dotfiles, install VS Code extensions, apply macOS settings
  core      Install core terminal tools only, then link dotfiles and apply macOS settings
  dev       Install language runtimes and editors only
  apps      Install GUI apps only
  fonts     Install fonts only
  latex     Install MacTeX only
  links     Link dotfiles only
  macos     Apply macOS settings only
  vscode    Install VS Code extensions only

Examples:
  ./install.sh core
  ./install.sh dev
  ./install.sh apps
  ./install.sh fonts
EOF
}

brew_bundle() {
  local name="$1"
  local file="$DOTFILES_DIR/brew/Brewfile.$name"

  step "Installing $name packages"
  brew bundle --file "$file"
}

link_file() {
  local source="$1"
  local target="$2"

  # Make sure the target folder exists before creating the symlink.
  mkdir -p "$(dirname "$target")"

  if [ -e "$target" ] || [ -L "$target" ]; then
    if [ "$(readlink "$target" 2>/dev/null || true)" = "$source" ]; then
      printf 'Already linked: %s\n' "$target"
      return
    fi

    # Keep the existing file instead of deleting it.
    local backup="${target}.backup.$(date +%Y%m%d%H%M%S)"
    mv "$target" "$backup"
    printf 'Backed up: %s -> %s\n' "$target" "$backup"
  fi

  # A symlink keeps the real config in this repo while apps read it
  # from the normal macOS location.
  ln -s "$source" "$target"
  printf 'Linked: %s -> %s\n' "$target" "$source"
}

link_dotfiles() {
  step "Linking dotfiles"

  link_file "$DOTFILES_DIR/git/.gitconfig" "$HOME/.gitconfig"
  link_file "$DOTFILES_DIR/editorconfig/.editorconfig" "$HOME/.editorconfig"
  link_file "$DOTFILES_DIR/zsh/.zshrc" "$HOME/.zshrc"
  link_file "$DOTFILES_DIR/starship/starship.toml" "$HOME/.config/starship.toml"
  link_file "$DOTFILES_DIR/ghostty/config" "$HOME/.config/ghostty/config"
  link_file "$DOTFILES_DIR/vscode/settings.json" "$HOME/Library/Application Support/Code/User/settings.json"
  link_file "$DOTFILES_DIR/vscode/snippets" "$HOME/Library/Application Support/Code/User/snippets"
  link_file "$DOTFILES_DIR/nvim" "$HOME/.config/nvim"
}

install_vscode_extensions() {
  step "Installing VS Code extensions"

  if command -v code >/dev/null 2>&1; then
    while IFS= read -r extension; do
      [ -z "$extension" ] && continue
      printf 'Installing extension: %s\n' "$extension"
      code --install-extension "$extension"
    done < "$DOTFILES_DIR/vscode/extensions.txt"
  else
    echo "VS Code CLI 'code' was not found. Open VS Code and install the shell command, then install extensions from vscode/extensions.txt."
  fi
}

install_rust_toolchain() {
  step "Installing Rust toolchain"

  export PATH="$(brew --prefix rustup)/bin:$HOME/.cargo/bin:$PATH"

  if ! command -v rustup >/dev/null 2>&1; then
    echo "rustup was not found after brew install."
    exit 1
  fi

  if ! rustup toolchain list 2>/dev/null | grep -q '^stable'; then
    rustup toolchain install stable
  fi

  rustup default stable
  rustup component add rustfmt clippy rust-analyzer
}

apply_macos_settings() {
  step "Applying macOS settings"
  "$DOTFILES_DIR/macos/defaults.sh"
}

needs_brew() {
  case "$INSTALL_TARGET" in
    all|core|dev|apps|fonts|latex) return 0 ;;
    *) return 1 ;;
  esac
}

if [ "$INSTALL_TARGET" = "-h" ] || [ "$INSTALL_TARGET" = "--help" ]; then
  usage
  exit 0
fi

if needs_brew; then
  step "Checking Homebrew"

  if ! command -v brew >/dev/null 2>&1; then
    echo "Homebrew is not installed. Install it from https://brew.sh/ and rerun this script."
    exit 1
  fi
fi

case "$INSTALL_TARGET" in
  all)
    brew_bundle core
    brew_bundle dev
    install_rust_toolchain
    brew_bundle apps
    brew_bundle fonts
    brew_bundle latex
    link_dotfiles
    install_vscode_extensions
    apply_macos_settings
    ;;
  core)
    brew_bundle core
    link_dotfiles
    apply_macos_settings
    ;;
  dev)
    brew_bundle "$INSTALL_TARGET"
    install_rust_toolchain
    ;;
  apps|fonts|latex)
    brew_bundle "$INSTALL_TARGET"
    ;;
  links)
    link_dotfiles
    ;;
  macos)
    apply_macos_settings
    ;;
  vscode)
    install_vscode_extensions
    ;;
  *)
    echo "Unknown target: $INSTALL_TARGET"
    usage
    exit 1
    ;;
esac

step "Done"
echo "Restart your terminal for shell and font changes to apply."

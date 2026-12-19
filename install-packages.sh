#!/usr/bin/env bash

set -euo pipefail

DOTFILES_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"

# Install packages
sudo pacman -Syu --needed \
    fish \
    zoxide \
    starship \
    eza \
    bat \
    ripgrep \
    kitty \
    neovim \
    rustup \
    fastfetch \
    git \
    base-devel \
    stow \
    umbriel \
    noctalia \
    noctalia-greeter \
    luciole

# Set up Rust
rustup default stable

# Install paru
BUILD_DIR="$(mktemp -d)"
trap 'rm -rf "$BUILD_DIR"' EXIT

git clone https://aur.archlinux.org/paru.git "$BUILD_DIR/paru"

cd "$BUILD_DIR/paru"

makepkg -si

# Stow dotfiles
stow --dir="$DOTFILES_DIR" --target="$HOME" \
    fish \
    starship \
    kitty \
    nvim \
    umbriel \
    noctalia \
    luciole \
    spotify

# Set Fish as default shell
FISH_PATH="$(command -v fish)"

if [[ -z "$FISH_PATH" ]]; then
    echo "Error: Fish was not found."
    exit 1
fi

chsh -s "$FISH_PATH"

echo "Installation complete!"

#!/usr/bin/env bash

set -Eeuo pipefail

SCRIPT_NAME="${0##*/}"

info() { printf '\033[1;34m[INFO]\033[0m %s\n' "$*"; }
warn() { printf '\033[1;33m[WARN]\033[0m %s\n' "$*" >&2; }
error() { printf '\033[1;31m[ERROR]\033[0m %s\n' "$*" >&2; }

usage() {
  cat <<USAGE
Usage: ./$SCRIPT_NAME

Installs packages for my dotfiles.
USAGE
}

if [[ "${1:-}" == "-h" || "${1:-}" == "--help" ]]; then
  usage
  exit 0
fi

if [[ $# -gt 0 ]]; then
  error "Unknown argument: $1"
  usage
  exit 2
fi

if [[ "$EUID" -eq 0 ]]; then
  error "Run this script as your regular user, not as root. It uses sudo/pacman and makepkg as needed."
  exit 1
fi

if [[ ! -r /etc/os-release ]]; then
  error "Cannot identify the operating system (/etc/os-release is missing)."
  exit 1
fi

source /etc/os-release

if [[ "${ID:-}" != "cachyos" ]]; then
  error "This script is specifically for CachyOS. Detected: ${PRETTY_NAME:-unknown} (ID=${ID:-unknown})."
  exit 1
fi

for command_name in pacman makepkg; do
  if ! command -v "$command_name" >/dev/null 2>&1; then
    error "Required command not found: $command_name"
    exit 1
  fi
done

if ! command -v sudo >/dev/null 2>&1; then
  error "sudo is required but was not found. Install/configure sudo, then rerun this script."
  exit 1
fi

PACMAN_PACKAGES=(
  # Shell and CLI tools referenced by config.fish
  fish
  fastfetch
  starship
  zoxide
  eza
  bat
  ripgrep

  # Terminal and desktop environment
  kitty
  noctalia
  qt6ct

  # Neovim and external formatter referenced by the Neovim config
  neovim

  # Font support
  ttf-hack-nerd

  # Rust toolchain and tools required to build AUR packages
  rustup
  base-devel

  # Git is required to clone Paru and for Neovim plugin bootstrap
  git

  # GNU Stow
  stow

  # CachyOS utility
  cachyos-rate-mirrors
)

info "Refreshing CachyOS package databases and installing repository packages."
info "pacman may prompt for confirmation before making system changes."
sudo pacman -Syu --needed "${PACMAN_PACKAGES[@]}"

for command_name in git rustup; do
  if ! command -v "$command_name" >/dev/null 2>&1; then
    error "$command_name was not found after the repository package installation step."
    exit 1
  fi
done

info "Setting the Rust default toolchain to stable."
rustup default stable

if command -v paru >/dev/null 2>&1; then
  info "Paru is already installed; skipping its bootstrap build."
else
  info "Cloning Paru from the official Arch User Repository."
  PARU_BUILD_ROOT="$(mktemp -d -t paru-build.XXXXXX)"
  git clone --depth=1 https://aur.archlinux.org/paru.git "$PARU_BUILD_ROOT/paru"

  info "Building and installing Paru. Review the PKGBUILD/build prompts before approving."
  (
    cd "$PARU_BUILD_ROOT/paru"
    makepkg -si
  )

  rm -rf -- "$PARU_BUILD_ROOT"
fi

if ! command -v paru >/dev/null 2>&1; then
  error "Paru was not available after its installation step."
  exit 1
fi

if ! command -v cargo >/dev/null 2>&1; then
  error "cargo is not available after setting the Rust stable toolchain."
  exit 1
fi

if cargo install --list 2>/dev/null | grep -qE '^tree-sitter-cli v'; then
  info "tree-sitter-cli is already installed; skipping Cargo install."
else
  info "Installing tree-sitter-cli with Cargo. This may take several minutes."
  cargo install tree-sitter-cli
fi

info "Installing Umbriel from the AUR using Paru."
paru -S --needed umbriel-git

printf '\n'
info "CachyOS dependency installation completed."
info "No dotfiles were copied, linked, or modified."
info "Your Fish configuration already adds ~/.cargo/bin to Fish's PATH."
info "Neovim plugins and the configured Mason LSPs are managed by Neovim after its configuration is applied and Neovim is launched."

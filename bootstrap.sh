#!/bin/bash

set -e

HOSTNAME=$(hostname)
DOTFILES_DIR="$HOME/Dotfiles"

echo "Setting up dotfiles for: $HOSTNAME"
cd "$DOTFILES_DIR"

# Common packages (all machines)
COMMON_PACKAGES=(
  "bash"
  "starship"
  "nvim"
  "git"
  "terminal"
  "lazygit"
  "btop"
  "fastfetch"
  "scripts"
)

# Machine specific packages
if [[ "$HOSTNAME" == "arch-desktop" ]]; then
  MACHINE_PACKAGES=("hypr-desktop")
elif [[ "$HOSTNAME" == "arch-laptop" ]]; then
  MACHINE_PACKAGES=("hypr-laptop")
else
  echo "Unknown hostname: $HOSTNAME"
  echo "Please stow packages manually"
  exit 1
fi

# Stow machine specific packages
echo "Stowing common packages..."
for package in "${COMMON_PACKAGES[@]}"; do
    if [[ -d "$package" ]]; then
        echo "  - $package"
        stow "$package"
    else
        echo "  - $package (skipped - not found)"
    fi
done

# Stow machine-specific packages
echo "Stowing machine-specific packages..."
for package in "${MACHINE_PACKAGES[@]}"; do
    if [[ -d "$package" ]]; then
        echo "  - $package"
        stow "$package"
    else
        echo "  - $package (skipped - not found)"
    fi
done

echo "Done! Dotfiles deployed."

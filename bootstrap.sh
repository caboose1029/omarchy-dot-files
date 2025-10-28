#!/bin/bash

set -e

HOSTNAME=$(hostname)
DOTFILES_DIR="$HOME/Dotfiles"

echo "================================"
echo "Dotfiles Setup for: $HOSTNAME"
echo "================================"
echo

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

# Machine-specific packages
if [[ "$HOSTNAME" == "arch-desktop" ]]; then
    MACHINE_PACKAGES=("hypr-desktop")
    echo "Detected: Desktop"
elif [[ "$HOSTNAME" == "arch-laptop" ]]; then
    MACHINE_PACKAGES=("hypr-laptop")
    echo "Detected: Laptop"
else
    echo "Unknown hostname: $HOSTNAME"
    echo "Please specify machine type or stow packages manually"
    echo
    echo "Usage: ./bootstrap.sh [desktop|laptop]"
    exit 1
fi

# Allow manual override
if [[ -n "$1" ]]; then
    if [[ "$1" == "desktop" ]]; then
        MACHINE_PACKAGES=("hypr-desktop")
        echo "Manual override: Using desktop configuration"
    elif [[ "$1" == "laptop" ]]; then
        MACHINE_PACKAGES=("hypr-laptop")
        echo "Manual override: Using laptop configuration"
    else
        echo "Invalid argument. Use 'desktop' or 'laptop'"
        exit 1
    fi
fi

echo

# Stow common packages
echo "Stowing common packages..."
for package in "${COMMON_PACKAGES[@]}"; do
    if [[ -d "$package" ]]; then
        echo "  ✓ $package"
        stow -R "$package" 2>/dev/null || {
            echo "    ⚠ Failed to stow $package (may need --adopt)"
        }
    else
        echo "  ✗ $package (not found)"
    fi
done

echo

# Stow machine-specific packages
echo "Stowing machine-specific packages..."
for package in "${MACHINE_PACKAGES[@]}"; do
    if [[ -d "$package" ]]; then
        echo "  ✓ $package"
        stow -R "$package" 2>/dev/null || {
            echo "    ⚠ Failed to stow $package (may need --adopt)"
        }
    else
        echo "  ✗ $package (not found)"
    fi
done

echo
echo "================================"
echo "Dotfiles deployment complete!"
echo "================================"
echo
echo "Note: Omarchy-managed symlinks (theme.lua, current.theme) are"
echo "automatically created by Omarchy's theme system."

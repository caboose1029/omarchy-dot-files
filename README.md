# Ryan's Dotfiles

Personal configuration files managed with GNU Stow for Omarchy OS (Arch-based).

## 🖥️ System Information

- **OS**: Omarchy OS (Arch Linux)
- **WM**: Hyprland (Wayland)
- **Shell**: Bash with Starship prompt
- **Terminal**: Alacritty, Kitty, Ghostty
- **Editor**: Neovim with LazyVim

## 📦 Package Structure

### Common (All Machines)
- `bash/` - Shell configuration (.bashrc, .bash_profile, .profile)
- `starship/` - Starship prompt configuration
- `nvim/` - Neovim with LazyVim setup
- `git/` - Git configuration and aliases
- `terminal/` - Alacritty, Kitty, Ghostty configs
- `lazygit/` - LazyGit TUI configuration
- `btop/` - System monitor configuration
- `fastfetch/` - System info tool configuration
- `scripts/` - Custom utility scripts

### Machine-Specific
- `hypr-desktop/` - Hyprland config for desktop (dual monitors)
- `hypr-laptop/` - Hyprland config for laptop (single display)

## 🚀 Setup on New Machine

### Prerequisites
```bash
# Install GNU Stow
sudo pacman -S stow

# Clone this repository
git clone <your-repo-url> ~/Dotfiles
cd ~/Dotfiles
```

### Quick Setup
```bash
# Automatic (detects hostname)
./bootstrap.sh

# Manual (specify machine type)
./bootstrap.sh desktop  # or laptop
```

### Manual Setup
```bash
cd ~/Dotfiles

# Stow individual packages
stow bash
stow starship
stow nvim
# ... etc

# Or stow everything
stow */
```

## 🔧 Usage

### Adding New Configs
```bash
cd ~/Dotfiles

# Create package structure
mkdir -p new-package/.config/app-name

# Copy existing config
cp ~/.config/app-name/config new-package/.config/app-name/

# Stow it
stow --adopt new-package

# Commit
git add new-package/
git commit -m "Add app-name configuration"
```

### Updating Configs
Configs are symlinked, so just edit them normally:
```bash
nvim ~/.config/nvim/init.lua  # Edits ~/Dotfiles/nvim/.config/nvim/init.lua
```

Changes are immediately reflected in the Dotfiles directory. Commit when ready:
```bash
cd ~/Dotfiles
git add nvim/
git commit -m "Update nvim configuration"
```

### Removing a Package
```bash
cd ~/Dotfiles
stow -D package-name  # Removes symlinks, keeps files in Dotfiles/
```

## 🎨 Omarchy Integration

Some configs integrate with Omarchy's theme system via symlinks:
- `~/.config/nvim/lua/plugins/theme.lua` → Omarchy's neovim theme
- `~/.config/btop/themes/current.theme` → Omarchy's btop theme

These symlinks are **not managed by Stow** and are automatically created by Omarchy.

## 🔄 Syncing Between Machines
```bash
cd ~/Dotfiles

# Pull latest changes
git pull

# Re-stow updated packages
stow -R bash nvim  # etc.
```

## 📝 Notes

### Desktop vs Laptop
- **Desktop**: Dual 1920x1080@100Hz monitors (HDMI-A-1, DP-1)
- **Laptop**: Single display (config TBD)

Key differences:
- `monitors.conf` - Display configuration
- `hypridle.conf` - Power management settings
- `bindings.conf` - Machine-specific keybinds

### Ignored Files
- `lazy-lock.json` - Neovim plugin lockfile (machine-specific)
- `*.bak` - Backup files
- Theme symlinks - Managed by Omarchy

## 🛠️ Troubleshooting

### Conflicts when stowing
If stow reports conflicts:
```bash
stow --adopt package-name  # Moves existing files into Dotfiles and creates symlinks
```

### Verify symlinks
```bash
readlink ~/.bashrc  # Should point to Dotfiles/bash/.bashrc
ls -la ~/.config/nvim/  # Should show symlinks to Dotfiles
```

### Reset a package
```bash
stow -D package-name  # Remove symlinks
stow package-name     # Re-create symlinks
```

## 📚 Resources

- [GNU Stow Manual](https://www.gnu.org/software/stow/manual/stow.html)
- [Arch Wiki - Dotfiles](https://wiki.archlinux.org/title/Dotfiles)
- [Omarchy Documentation](https://github.com/omarchy/omarchy)

## 📄 License

Personal configuration files. Feel free to reference but customize for your own needs.

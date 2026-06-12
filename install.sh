#!/bin/bash
set -e

DOTFILES="$HOME/Projects/dotfiles"

echo "Installing dotfiles from $DOTFILES..."

# Backup existing
[ -f "$HOME/.zshrc" ] && [ ! -L "$HOME/.zshrc" ] && mv "$HOME/.zshrc" "$HOME/.zshrc.backup"
[ -f "$HOME/.tmux.conf" ] && [ ! -L "$HOME/.tmux.conf" ] && mv "$HOME/.tmux.conf" "$HOME/.tmux.conf.backup"
[ -f "$HOME/.gitconfig" ] && [ ! -L "$HOME/.gitconfig" ] && mv "$HOME/.gitconfig" "$HOME/.gitconfig.backup"

# Symlinks
ln -sf "$DOTFILES/shell/zshrc" "$HOME/.zshrc"
ln -sf "$DOTFILES/tmux/tmux.conf" "$HOME/.tmux.conf"
ln -sf "$DOTFILES/git/gitconfig" "$HOME/.gitconfig"
ln -sf "$DOTFILES/git/gitignore_global" "$HOME/.gitignore_global"

# VSCodium (copy, not symlink)
mkdir -p "$HOME/.config/VSCodium/User"
cp "$DOTFILES/vscode/settings.json" "$HOME/.config/VSCodium/User/settings.json"

# Starship / bat / mpv
mkdir -p "$HOME/.config/bat" "$HOME/.config/mpv"
ln -sf "$DOTFILES/starship/starship.toml" "$HOME/.config/starship.toml"
ln -sf "$DOTFILES/bat/config" "$HOME/.config/bat/config"
ln -sf "$DOTFILES/mpv/mpv.conf" "$HOME/.config/mpv/mpv.conf"

# Firefox: user-overrides.js копіюється вручну в профіль
# (~/.config/mozilla/firefox/<профіль>/), потім запустити updater.sh -s -d

echo "✓ Dotfiles installed"
echo "Run 'exec zsh' to reload shell"

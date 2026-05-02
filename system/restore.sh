#!/bin/bash
# Run after fresh Fedora install + run install.sh from dotfiles

# Flatpak apps
xargs -a installed-flatpak.txt -I {} flatpak install -y flathub {}

# pipx tools
while read -r tool; do
  pipx install "$tool"
done < installed-pipx.txt

# VS Code extensions
while read -r ext; do
  code --install-extension "$ext"
done < installed-vscode.txt

echo "Software restored. DNF packages: install manually as needed (file installed-dnf.txt)"

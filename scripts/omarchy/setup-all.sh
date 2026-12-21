#!/usr/bin/env bash

set -e

echo -e "Setting up configurations...\n"

./scripts/omarchy/setup/setup-agent-skills.sh
./scripts/omarchy/setup/setup-dotfiles.sh
./scripts/omarchy/setup/setup-font.sh
./scripts/omarchy/setup/setup-git.sh
./scripts/omarchy/setup/setup-theme.sh
./scripts/omarchy/setup/setup-background.sh
./scripts/omarchy/setup/setup-default-browser.sh
./scripts/omarchy/setup/setup-default-terminal.sh
./scripts/omarchy/setup/setup-waybar-transparency.sh
./scripts/omarchy/setup/setup-tmux-plugin-manager.sh

echo "Finished setting up configurations..."

# reboot
~/.local/share/omarchy/bin/omarchy-system-reboot

#!/usr/bin/env bash

set -e

echo -e "Setting up configurations...\n"

bash ./scripts/termux/setup/setup-dotfiles.sh
bash ./scripts/termux/setup/setup-tmux-plugin-manager.sh
bash ./scripts/termux/setup/setup-font.sh

echo "Finished setting up configurations..."

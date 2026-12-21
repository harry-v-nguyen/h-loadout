#!/usr/bin/env bash

set -e

echo -e "Setting up configurations...\n"

./scripts/ubuntu-24.04/setup/setup-agent-skills.sh
./scripts/ubuntu-24.04/setup/setup-dotfiles.sh
./scripts/ubuntu-24.04/setup/setup-git.sh
./scripts/ubuntu-24.04/setup/setup-tmux-plugin-manager.sh

echo "Finished setting up configurations..."

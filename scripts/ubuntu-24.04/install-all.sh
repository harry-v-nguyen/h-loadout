#!/usr/bin/env bash

set -e

echo -e "Installing specified packages...\n"

sudo apt-get update
sudo apt-get install -y build-essential ca-certificates curl git ncurses-term unzip

./scripts/ubuntu-24.04/install/install-bash-completion.sh
./scripts/ubuntu-24.04/install/install-fzf.sh
./scripts/ubuntu-24.04/install/install-lsof.sh
./scripts/ubuntu-24.04/install/install-mise.sh
./scripts/ubuntu-24.04/install/install-go.sh
./scripts/ubuntu-24.04/install/install-neofetch.sh
./scripts/ubuntu-24.04/install/install-node.sh
./scripts/ubuntu-24.04/install/install-codex.sh
./scripts/ubuntu-24.04/install/install-docker.sh
./scripts/ubuntu-24.04/install/install-nvim.sh
./scripts/ubuntu-24.04/install/install-python.sh
./scripts/ubuntu-24.04/install/install-ripgrep.sh
./scripts/ubuntu-24.04/install/install-starship.sh
./scripts/ubuntu-24.04/install/install-stow.sh
./scripts/ubuntu-24.04/install/install-tmux.sh

echo "Finished installing specified packages..."

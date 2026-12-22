#!/usr/bin/env bash

set -e

if ! command -v termux-info &> /dev/null; then
    echo "Run this script inside Termux." >&2
    exit 1
fi

echo "Installing Termux packages..."

pkg update

bash ./scripts/termux/install/install-bash-completion.sh
bash ./scripts/termux/install/install-curl.sh
bash ./scripts/termux/install/install-fzf.sh
bash ./scripts/termux/install/install-gh.sh
bash ./scripts/termux/install/install-git.sh
bash ./scripts/termux/install/install-nvim.sh
bash ./scripts/termux/install/install-openssh.sh
bash ./scripts/termux/install/install-ripgrep.sh
bash ./scripts/termux/install/install-starship.sh
bash ./scripts/termux/install/install-stow.sh
bash ./scripts/termux/install/install-termux-api.sh
bash ./scripts/termux/install/install-tmux.sh
bash ./scripts/termux/install/install-which.sh

echo "Finished installing Termux packages..."

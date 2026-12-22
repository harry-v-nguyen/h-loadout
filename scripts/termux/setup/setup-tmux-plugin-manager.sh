#!/usr/bin/env bash

set -e

echo "Setting up TPM (Tmux Plugin Manager)..."

tpm="$HOME/.tmux/plugins/tpm"
if [ ! -x "$tpm/bin/install_plugins" ]; then
    git clone https://github.com/tmux-plugins/tpm "$tpm"
fi

echo "Setting up Tmux plugins..."
bash "$tpm/bin/install_plugins"

#!/usr/bin/env bash

set -e

echo "Setting up TPM (Tmux Plugin Manager)..."

git clone https://github.com/tmux-plugins/tpm ~/.tmux/plugins/tpm

echo "Setting up Tmux plugins..."
~/.tmux/plugins/tpm/bin/install_plugins

#!/usr/bin/env bash

set -e
set -o pipefail

echo "Installing Starship..."

if [ ! -x "$HOME/.local/bin/starship" ]; then
    mkdir -p "$HOME/.local/bin"
    curl -fsSL https://starship.rs/install.sh | sh -s -- -y -b "$HOME/.local/bin"
fi

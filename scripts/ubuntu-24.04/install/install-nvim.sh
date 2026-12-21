#!/usr/bin/env bash

set -e

echo "Installing Neovim..."

"$HOME/.local/bin/mise" use --global neovim@latest

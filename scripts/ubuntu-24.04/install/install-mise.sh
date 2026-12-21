#!/usr/bin/env bash

set -e
set -o pipefail

echo "Installing mise..."

if [ ! -x "$HOME/.local/bin/mise" ]; then
    curl -fsSL https://mise.run | MISE_INSTALL_PATH="$HOME/.local/bin/mise" sh
fi

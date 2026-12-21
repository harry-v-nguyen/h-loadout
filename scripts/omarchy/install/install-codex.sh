#!/usr/bin/env bash

set -e

echo "Installing codex..."

installer="$HOME/.local/share/omarchy/bin/omarchy-install-ai-cli"
if [ -x "$installer" ]; then
    "$installer" codex
else
    omarchy install ai cli codex
fi

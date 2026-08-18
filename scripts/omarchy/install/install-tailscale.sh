#!/usr/bin/env bash

set -e

echo "Installing tailscale..."

~/.local/share/omarchy/bin/omarchy-pkg-add "tailscale"

sudo systemctl enable --now tailscaled

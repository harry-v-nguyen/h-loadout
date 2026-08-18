#!/usr/bin/env bash

set -e

echo "Installing openssh..."

~/.local/share/omarchy/bin/omarchy-pkg-add "openssh"

sudo systemctl enable --now sshd

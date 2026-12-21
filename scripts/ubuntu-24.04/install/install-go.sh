#!/usr/bin/env bash

set -e

echo "Installing Go and gopls..."

"$HOME/.local/bin/mise" use --global go@latest
GOBIN="$HOME/.local/bin" "$HOME/.local/bin/mise" exec go -- go install golang.org/x/tools/gopls@latest

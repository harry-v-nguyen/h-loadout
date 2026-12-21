#!/usr/bin/env bash

set -e

echo "Installing Codex..."

export PATH="$HOME/.local/bin:$PATH"
"$HOME/.local/bin/mise" exec node@26 -- npm install --global --prefix "$HOME/.local" @openai/codex

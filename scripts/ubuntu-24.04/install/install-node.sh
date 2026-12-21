#!/usr/bin/env bash

set -e

echo "Installing Node.js 26..."

"$HOME/.local/bin/mise" use --global node@26

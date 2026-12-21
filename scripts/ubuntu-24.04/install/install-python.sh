#!/usr/bin/env bash

set -e

echo "Installing Python 3.14..."

"$HOME/.local/bin/mise" use --global python@3.14

#!/usr/bin/env bash

set -e

echo "Installing fzf..."

# The dev container image excludes most files under /usr/share/doc.
sudo apt-get install -y --reinstall \
    -o 'Dpkg::Options::=--path-include=/usr/share/doc/fzf/examples/key-bindings.bash' fzf

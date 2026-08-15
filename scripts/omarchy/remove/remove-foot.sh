#!/usr/bin/env bash

set -e

if ~/.local/share/omarchy/bin/omarchy-pkg-present "foot"; then
    echo "Removing foot..."
    ~/.local/share/omarchy/bin/omarchy-pkg-drop "foot"

    rm ~/.local/share/applications/foot.desktop
fi

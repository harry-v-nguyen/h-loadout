#!/usr/bin/env bash

set -e

if ! command -v termux-reload-settings &> /dev/null; then
    echo "Run this script inside Termux." >&2
    exit 1
fi

echo "Setting up JetBrains Mono Nerd Font Mono..."

font="$HOME/.termux/font.ttf"
mkdir -p "$(dirname "$font")"

download=$(mktemp "$font.XXXXXX")
trap 'rm -f -- "$download"' EXIT

curl --fail --location --silent --show-error \
    "https://raw.githubusercontent.com/ryanoasis/nerd-fonts/v3.4.0/patched-fonts/JetBrainsMono/Ligatures/Regular/JetBrainsMonoNerdFontMono-Regular.ttf" \
    --output "$download"

# Replace the file without writing to the font Termux has open.
if ! cmp -s -- "$download" "$font"; then
    mv -T --backup=numbered -- "$download" "$font"
fi

termux-reload-settings

#!/usr/bin/env bash

set -e

echo "Setting up dotfiles..."

mkdir -p "$HOME/.config"

# bash
target="$HOME/.bashrc"
[ -e "$target" ] && [ ! -L "$target" ] && mv -T --backup=numbered "$target" "$target.bak"

# nvim
target="$HOME/.config/nvim"
[ -e "$target" ] && [ ! -L "$target" ] && mv -T --backup=numbered "$target" "$target.bak"

# starship
target="$HOME/.config/starship.toml"
[ -e "$target" ] && [ ! -L "$target" ] && mv -T --backup=numbered "$target" "$target.bak"

# tmux
target="$HOME/.tmux.conf"
[ -e "$target" ] && [ ! -L "$target" ] && mv -T --backup=numbered "$target" "$target.bak"

stow -d configurations -t "$HOME" bash nvim starship tmux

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

# agent skills
backup_dir="$HOME/.agents/skills-bak"

target="$HOME/.agents/skills/find-skills"
if [ -e "$target" ] && [ ! -L "$target" ]; then
    mkdir -p "$backup_dir"
    mv -T --backup=numbered "$target" "$backup_dir/find-skills"
fi

target="$HOME/.agents/skills/frontend-design"
if [ -e "$target" ] && [ ! -L "$target" ]; then
    mkdir -p "$backup_dir"
    mv -T --backup=numbered "$target" "$backup_dir/frontend-design"
fi

stow -d configurations -t "$HOME" agents bash nvim starship tmux

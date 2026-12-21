# Repository Guidelines

## Project Structure

- `configurations/` contains GNU Stow packages. Each package mirrors its destination under `$HOME`. For example, `configurations/nvim/.config/nvim/` maps to `~/.config/nvim/`.
- Neovim loads shared settings from `lua/config/` and plugin specifications from `lua/plugins/` within its configuration directory.
- `scripts/omarchy/`, `scripts/fedora/`, and `scripts/ubuntu-22.04/` contain distro-specific provisioning scripts. `scripts/arch-archived/` contains legacy Arch scripts. `images/` holds wallpapers and profile pictures.

## Setup and Development Commands

Run commands from the repository root. This repository requires no build step.

- `./scripts/fedora/fresh-install.sh` runs package installation and dotfile setup. Ubuntu 22.04 follows the same sequence through its own entry point.
- `./scripts/omarchy/fresh-install.sh` updates Omarchy, removes selected apps, installs packages, and applies settings. Its final setup step reboots the machine.
- `./scripts/omarchy/install/install-go.sh` runs one installer. Use the matching distro's script when working on an individual package.
- `stow -n -v -d configurations -t "$HOME" nvim` previews Neovim symlinks and reports conflicts. Drop `-n` to apply the links.

## Coding Style and Naming

Use `#!/usr/bin/env bash` and `set -e` for new provisioning scripts. Match the surrounding indentation, quote paths, and keep each script focused on one operation. Use executable, lowercase filenames such as `install-go.sh`, `setup-default-browser.sh`, and `remove-typora.sh`. Update the corresponding `*-all.sh` when the script belongs in the standard workflow. Follow distro conventions for package management, including Omarchy's package helpers, Fedora's `dnf`, and Ubuntu's `apt`.

Indent Neovim Lua with tabs and follow the existing StyLua formatting configured through Conform. Use two spaces in Waybar JSONC.

## Testing and Review

- Run `bash -n scripts/omarchy/install/install-go.sh` with the path of each changed Bash script. The repository has no automated test suite or coverage target.
- Run the affected script on its target distro, preferably in a disposable environment for package removals or full setup. Preview dotfile links with Stow. For Neovim changes, restart with the updated configuration and run `:checkhealth`.
- Use a short, imperative commit subject. Recent history often uses `feat:`, as in `feat: setup waybar transparency`.
- In pull requests, name the affected distros or tools, summarize validation, link any related issue, and include screenshots for visible desktop changes.

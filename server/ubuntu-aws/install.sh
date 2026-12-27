#!/usr/bin/env bash
set -euo pipefail

# Pasang shell zsh + Starship + zoxide + tmux + ncdu + Neovim di server Ubuntu (AWS).
# Jalankan di server sebagai user ubuntu: bash install.sh

sudo apt update
sudo apt install -y zsh zoxide fzf zsh-autosuggestions zsh-syntax-highlighting tmux ncdu neovim kitty-terminfo

# Starship ke ~/.local/bin: user ubuntu di AWS tidak punya password,
# installer bawaan ke /usr/local/bin meminta sudo password.
mkdir -p "$HOME/.local/bin"
curl -sS https://starship.rs/install.sh | sh -s -- -y -b "$HOME/.local/bin"

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cp "$SCRIPT_DIR/.zshrc" "$HOME/.zshrc"
cp "$SCRIPT_DIR/.tmux.conf" "$HOME/.tmux.conf"
cp "$SCRIPT_DIR/.gitconfig" "$HOME/.gitconfig"
mkdir -p "$HOME/.config/nvim" "$HOME/.config"
cp "$SCRIPT_DIR/nvim/init.lua" "$HOME/.config/nvim/init.lua"
cp "$SCRIPT_DIR/starship/starship.toml" "$HOME/.config/starship.toml"

# chsh meminta password user yang tidak ada di AWS, pakai usermod.
sudo usermod -s /usr/bin/zsh "$USER"

echo "Selesai. Keluar dan masuk SSH lagi, atau jalankan: exec zsh"

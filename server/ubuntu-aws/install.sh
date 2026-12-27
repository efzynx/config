#!/usr/bin/env bash
set -euo pipefail

# Pasang shell zsh + Starship + zoxide di server Ubuntu (AWS).
# Jalankan di server sebagai user ubuntu: bash install.sh

sudo apt update
sudo apt install -y zsh zoxide fzf zsh-autosuggestions zsh-syntax-highlighting

# Starship ke ~/.local/bin: user ubuntu di AWS tidak punya password,
# installer bawaan ke /usr/local/bin meminta sudo password.
mkdir -p "$HOME/.local/bin"
curl -sS https://starship.rs/install.sh | sh -s -- -y -b "$HOME/.local/bin"

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cp "$SCRIPT_DIR/.zshrc" "$HOME/.zshrc"

# chsh meminta password user yang tidak ada di AWS, pakai usermod.
sudo usermod -s /usr/bin/zsh "$USER"

echo "Selesai. Keluar dan masuk SSH lagi, atau jalankan: exec zsh"

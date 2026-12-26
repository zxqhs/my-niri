#!/usr/bin/env bash
set -euo pipefail

src=$(cd "$(dirname "$0")" && pwd)
apps=~/Документы/ПРИЛОЖЕНИЯ
conf=~/.config/niri
state=~/.local/state/noctalia
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

sudo pacman -Syu --needed base-devel git curl niri noctalia kitty yazi thunar neovim fish \
  wireplumber playerctl pavucontrol telegram-desktop discord firefox obsidian nodejs npm cmatrix
sudo npm install -g @deepseek-ai/dsh

if ! command -v AyuGram >/dev/null; then
  git clone https://aur.archlinux.org/ayugram-desktop-bin.git "$tmp/ayugram"
  (cd "$tmp/ayugram" && makepkg -si)
fi

if [[ ! -x $apps/ZenBrowser/zen/zen ]]; then
  mkdir -p "$apps/ZenBrowser"
  curl -fsSL https://github.com/zen-browser/desktop/releases/latest/download/zen.linux-x86_64.tar.xz |
    tar -xJ -C "$apps/ZenBrowser"
fi

if [[ ! -d $apps/ArtCraft ]]; then
  mkdir -p "$apps"
  curl -fLo "$tmp/artcraft.AppImage" https://github.com/storytold/craft-launcher/releases/download/v0.21.3/artcraft-launcher-0.21.3-linux-x86_64.AppImage
  chmod +x "$tmp/artcraft.AppImage"
  (cd "$tmp" && ./artcraft.AppImage --appimage-extract >/dev/null)
  mv "$tmp/squashfs-root" "$apps/ArtCraft"
fi

put() { install -D -m644 --backup=numbered "$1" "$2"; }

sed '/vicinae/d' "$src/niri/config.kdl" >"$tmp/config.kdl"  # vicinae не ставим, бинд убираем
sed "s|/home/ninshi|$HOME|g" "$src/noctalia/settings.toml" >"$tmp/settings.toml"
put "$tmp/config.kdl" "$conf/config.kdl"
put "$tmp/settings.toml" "$state/settings.toml"
put "$src/noctalia/state.toml" "$state/state.toml"
touch "$conf/noctalia.kdl"
niri validate

#!/usr/bin/env bash
set -euo pipefail

src=$(cd "$(dirname "$0")" && pwd)
apps=~/Документы/ПРИЛОЖЕНИЯ
conf=~/.config/niri
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

sudo pacman -Syu --needed base-devel git curl niri noctalia kitty yazi thunar neovim fish \
  wireplumber playerctl pavucontrol telegram-desktop discord firefox obsidian nodejs npm
sudo npm install -g @deepseek-ai/dsh

if ! pacman -Qq ayugram-desktop &>/dev/null; then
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

mkdir -p "$conf"
[[ ! -f $conf/config.kdl ]] || cp --backup=numbered "$conf/config.kdl" "$conf/config.kdl.bak"
sed '/vicinae/d' "$src/config.kdl" >"$conf/config.kdl"  # vicinae не ставим, бинд убираем
touch "$conf/noctalia.kdl"
niri validate

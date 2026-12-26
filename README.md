<h1 align="center">my-<a href="https://github.com/niri-wm/niri">niri</a></h1>

<p align="center">
  <a href="https://github.com/noctalia-dev/noctalia">noctalia</a> shell, rounded corners, blur, smooth animations. Layouts: us,ru (Alt+Shift).
</p>

<p align="center">
  <a href="https://archlinux.org"><img alt="Arch Linux" src="https://img.shields.io/badge/distro-Arch_Linux-1793D1?style=flat-square"></a>
  <a href="https://github.com/niri-wm/niri"><img alt="niri" src="https://img.shields.io/badge/compositor-niri-E07A3F?style=flat-square"></a>
  <a href="https://github.com/noctalia-dev/noctalia"><img alt="noctalia" src="https://img.shields.io/badge/shell-noctalia-8A63D2?style=flat-square"></a>
</p>

<p align="center">
  <img width="1600" height="900" alt="screenshot" src="https://github.com/user-attachments/assets/92414d93-f5de-41d7-a9a5-cc872319a7d7" />
</p>

<h2 align="center">🚀 Install</h2>

```sh
git clone https://github.com/zxqhs/my-niri && bash my-niri/install.sh
```

`install.sh`:

* Updates the whole system (`pacman -Syu`).
* Installs packages from Arch repositories, the [AUR](https://aur.archlinux.org), and globally via [npm](https://github.com/npm/cli).
* Downloads [Zen](https://github.com/zen-browser/desktop) and [ArtCraft](https://github.com/storytold/craft-launcher) into `~/Документы/ПРИЛОЖЕНИЯ`.
* Replaces `~/.config/niri/config.kdl` and `~/.local/state/noctalia/{settings,state}.toml` (backups: `*.~1~`, `*.~2~`, …).

<h2 align="center">⌨️ Hotkeys</h2>

<kbd>Mod</kbd>+<kbd>Shift</kbd>+<kbd>/</kbd> shows the hotkey overlay.

**No confirmation:** <kbd>Mod</kbd>+<kbd>Ctrl</kbd>+<kbd>Backspace</kbd> reboots, <kbd>Mod</kbd>+<kbd>Ctrl</kbd>+<kbd>Escape</kbd> powers off.

<details>
<summary>Keybinding table</summary>

### 📦 Apps

| Keys | Action |
|---|---|
| <kbd>Mod</kbd>+<kbd>Return</kbd> | [kitty](https://github.com/kovidgoyal/kitty) |
| <kbd>Mod</kbd>+<kbd>Tab</kbd> | noctalia launcher |
| <kbd>Mod</kbd>+<kbd>E</kbd> / <kbd>Mod</kbd>+<kbd>Shift</kbd>+<kbd>E</kbd> | [yazi](https://github.com/sxyazi/yazi) / [thunar](https://gitlab.xfce.org/xfce/thunar) |
| <kbd>Mod</kbd>+<kbd>B</kbd> / <kbd>Mod</kbd>+<kbd>Ctrl</kbd>+<kbd>B</kbd> | Zen / [Firefox](https://www.mozilla.org/firefox/) |
| <kbd>Mod</kbd>+<kbd>Shift</kbd>+<kbd>B</kbd> | [Claude](https://claude.ai) (incognito) in Zen |
| <kbd>Mod</kbd>+<kbd>Z</kbd> / <kbd>Mod</kbd>+<kbd>Shift</kbd>+<kbd>Z</kbd> | [Telegram](https://github.com/telegramdesktop/tdesktop) / [AyuGram](https://github.com/AyuGram/AyuGramDesktop) |
| <kbd>Mod</kbd>+<kbd>C</kbd> | [Discord](https://discord.com) |
| <kbd>Mod</kbd>+<kbd>M</kbd> / <kbd>Mod</kbd>+<kbd>Shift</kbd>+<kbd>M</kbd> | [Obsidian](https://obsidian.md) / ArtCraft |
| <kbd>Mod</kbd>+<kbd>D</kbd> | [`dsh web`](https://github.com/deepseek-ai/deepseek-harness) |
| <kbd>Mod</kbd>+<kbd>Ctrl</kbd>+<kbd>V</kbd> / <kbd>Mod</kbd>+<kbd>Shift</kbd>+<kbd>V</kbd> | niri config / [fish](https://github.com/fish-shell/fish-shell) config |

### 🪟 Windows

| Keys | Action |
|---|---|
| <kbd>Mod</kbd>+<kbd>Q</kbd> | close window |
| <kbd>Mod</kbd>+<kbd>arrows</kbd> | focus |
| <kbd>Mod</kbd>+<kbd>Ctrl</kbd>+<kbd>arrows</kbd> | move column or window |
| <kbd>Mod</kbd>+<kbd>Shift</kbd>+<kbd>arrows</kbd> | resize |
| <kbd>Mod</kbd>+<kbd>R</kbd> / <kbd>Mod</kbd>+<kbd>Shift</kbd>+<kbd>R</kbd> / <kbd>Mod</kbd>+<kbd>Ctrl</kbd>+<kbd>R</kbd> | width / height / reset height |
| <kbd>Mod</kbd>+<kbd>Space</kbd> / <kbd>Mod</kbd>+<kbd>Shift</kbd>+<kbd>Space</kbd> | fullscreen / maximize column |
| <kbd>Mod</kbd>+<kbd>F</kbd> | center column |
| <kbd>Mod</kbd>+<kbd>W</kbd> / <kbd>Mod</kbd>+<kbd>Shift</kbd>+<kbd>W</kbd> | floating window / switch focus between layers |

### 🗂️ Workspaces

| Keys | Action |
|---|---|
| <kbd>Mod</kbd>+<kbd>1</kbd>…<kbd>4</kbd>, <kbd>Mod</kbd>+<kbd>A</kbd> | workspaces 1–5 |
| <kbd>Mod</kbd>+<kbd>Shift</kbd>+<kbd>1</kbd>…<kbd>4</kbd>, <kbd>Mod</kbd>+<kbd>Shift</kbd>+<kbd>A</kbd> | move column to workspace 1–5 |
| <kbd>Mod</kbd>+<kbd>Ctrl</kbd>+<kbd>Tab</kbd>, <kbd>Mod</kbd>+<kbd>Ctrl</kbd>+<kbd>CapsLock</kbd> | overview (also top-left corner) |

### ⚙️ System

| Keys | Action |
|---|---|
| <kbd>Alt</kbd>+<kbd>Tab</kbd> | screenshot |
| <kbd>Mod</kbd>+<kbd>S</kbd> | color picker |
| <kbd>Mod</kbd>+<kbd>wheel</kbd> | next / previous track |
| <kbd>Mod</kbd>+<kbd>Shift</kbd>+<kbd>wheel</kbd> | volume ±10% |
| <kbd>Mod</kbd>+<kbd>Backspace</kbd> | lock |
| <kbd>Mod</kbd>+<kbd>Ctrl</kbd>+<kbd>Backspace</kbd> | reboot |
| <kbd>Mod</kbd>+<kbd>Ctrl</kbd>+<kbd>Escape</kbd> | power off |
| <kbd>Mod</kbd>+<kbd>Ctrl</kbd>+<kbd>P</kbd> | quit niri |

</details>

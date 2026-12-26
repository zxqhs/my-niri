<h1 align="center"><a href="https://github.com/niri-wm/niri">niri</a> config</h1>

<p align="center">
  <a href="https://github.com/noctalia-dev/noctalia">noctalia</a> shell, rounded corners, blur, smooth animations. Layouts: us,ru (Alt+Shift).
</p>

<p align="center">
  <img width="1600" height="900" alt="screenshot" src="https://github.com/user-attachments/assets/92414d93-f5de-41d7-a9a5-cc872319a7d7" />
</p>

<h2 align="center">Install</h2>

```sh
git clone https://github.com/zxqhs/my-niri && bash my-niri/install.sh
```

`install.sh`:

* Updates the whole system (`pacman -Syu`).
* Installs packages from Arch repositories, the [AUR](https://aur.archlinux.org), and globally via [npm](https://github.com/npm/cli).
* Downloads [Zen](https://github.com/zen-browser/desktop) and [ArtCraft](https://github.com/storytold/craft-launcher) into `~/Документы/ПРИЛОЖЕНИЯ`.
* Replaces `~/.config/niri/config.kdl` and `~/.local/state/noctalia/{settings,state}.toml` (backups: `*.~1~`, `*.~2~`, …).

<h2 align="center">Hotkeys</h2>

`Mod+Shift+/` shows the hotkey overlay.

**No confirmation:** `Mod+Ctrl+Backspace` reboots, `Mod+Ctrl+Escape` powers off.

<details>
<summary>Keybinding table</summary>

| Keys | Action |
|---|---|
| `Mod+Return` | [kitty](https://github.com/kovidgoyal/kitty) |
| `Mod+Tab` | noctalia launcher |
| `Mod+E` / `Mod+Shift+E` | [yazi](https://github.com/sxyazi/yazi) / [thunar](https://gitlab.xfce.org/xfce/thunar) |
| `Mod+B` / `Mod+Ctrl+B` | Zen / [Firefox](https://www.mozilla.org/firefox/) |
| `Mod+Shift+B` | [Claude](https://claude.ai) (incognito) in Zen |
| `Mod+Z` / `Mod+Shift+Z` | [Telegram](https://github.com/telegramdesktop/tdesktop) / [AyuGram](https://github.com/AyuGram/AyuGramDesktop) |
| `Mod+C` | [Discord](https://discord.com) |
| `Mod+M` / `Mod+Shift+M` | [Obsidian](https://obsidian.md) / ArtCraft |
| `Mod+S` | color picker |
| `Mod+D` | [`dsh web`](https://github.com/deepseek-ai/deepseek-harness) |
| `Mod+Ctrl+V` / `Mod+Shift+V` | niri config / [fish](https://github.com/fish-shell/fish-shell) config |
| `Alt+Tab` | screenshot |
| `Mod+Q` | close window |
| `Mod+arrows` | focus |
| `Mod+Ctrl+arrows` | move column or window |
| `Mod+Shift+arrows` | resize |
| `Mod+1..4`, `Mod+A` | workspaces 1–5 |
| `Mod+Shift+1..4`, `Mod+Shift+A` | move column to workspace 1–5 |
| `Mod+R` / `Mod+Shift+R` / `Mod+Ctrl+R` | width / height / reset height |
| `Mod+Space` / `Mod+Shift+Space` | fullscreen / maximize column |
| `Mod+F` | center column |
| `Mod+W` / `Mod+Shift+W` | floating window / switch focus between layers |
| `Mod+Ctrl+Tab`, `Mod+Ctrl+CapsLock` | overview (also top-left corner) |
| `Mod+wheel` | next / previous track |
| `Mod+Shift+wheel` | volume ±10% |
| `Mod+Backspace` | lock |
| `Mod+Ctrl+Backspace` | reboot |
| `Mod+Ctrl+Escape` | power off |
| `Mod+Ctrl+P` | quit niri |

</details>

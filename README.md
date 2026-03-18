<div align="center">

```
  ░██████             ░██                                                             ░██            ░██████                                                             ░██
 ░██   ░██            ░██                                                             ░██           ░██   ░██                                                               
░██        ░██    ░██ ░████████   ░███████  ░██░████ ░████████  ░██    ░██ ░████████  ░██    ░██   ░██          ░██████   ░█████████████  ░██    ░██ ░██░████  ░██████   ░██
░██        ░██    ░██ ░██    ░██ ░██    ░██ ░███     ░██    ░██ ░██    ░██ ░██    ░██ ░██   ░██     ░████████        ░██  ░██   ░██   ░██ ░██    ░██ ░███           ░██  ░██
░██        ░██    ░██ ░██    ░██ ░█████████ ░██      ░██    ░██ ░██    ░██ ░██    ░██ ░███████             ░██  ░███████  ░██   ░██   ░██ ░██    ░██ ░██       ░███████  ░██
 ░██   ░██ ░██   ░███ ░███   ░██ ░██        ░██      ░███   ░██ ░██   ░███ ░██    ░██ ░██   ░██     ░██   ░██  ░██   ░██  ░██   ░██   ░██ ░██   ░███ ░██      ░██   ░██  ░██
  ░██████   ░█████░██ ░██░█████   ░███████  ░██      ░██░█████   ░█████░██ ░██    ░██ ░██    ░██     ░██████    ░█████░██ ░██   ░██   ░██  ░█████░██ ░██       ░█████░██ ░██
                  ░██                                ░██                                                                                                                    
            ░███████                                 ░██                                                                                                                    
                                                                                                                                                                            
```

# ⚔️ CYBERPUNK SAMURAI DOTFILES ⚔️

*A neon-soaked Wayland rice built on Fedora Linux — red as blood, cyan as neon.*

---

![Hyprland](https://img.shields.io/badge/WM-Hyprland-00FFFF?style=for-the-badge&logo=wayland&logoColor=black)
![Fedora](https://img.shields.io/badge/OS-Fedora-FF003C?style=for-the-badge&logo=fedora&logoColor=white)
![Waybar](https://img.shields.io/badge/Bar-Waybar-00FFFF?style=for-the-badge)
![Terminal](https://img.shields.io/badge/Terminal-Kitty-FF003C?style=for-the-badge)
![License](https://img.shields.io/badge/License-MIT-00FFFF?style=for-the-badge)

</div>

---

## 📸 Screenshots

> *Drop your screenshots here*

| Desktop | Launcher | Fetch |
|---------|----------|-------|
| ![desktop](screenshots/desktop.png) | ![launcher](screenshots/launcher.png) | ![fetch](screenshots/fastfetch.png) |

---

## 🎨 Color Palette

| Role | Hex |
|------|-----|
| Background | `#0a0a0f` |
| Foreground | `#e0e0e0` |
| Primary — Neon Red | `#ff2020` |
| Secondary — Neon Cyan | `#00FFFF` |
| Active Border (gradient) | `#ff2020` → `#cc0000` |
| Inactive Border | `#003830` |
| Surface | `#111118` |

---

## 🧩 Components

| Role | Tool |
|------|------|
| 🪟 Window Manager | [Hyprland](https://hyprland.org/) |
| 📊 Status Bar | [Waybar](https://github.com/Alexays/Waybar) |
| 🚀 App Launcher | [Vicinae](https://github.com/yourusername/vicinae) / [Wofi](https://hg.sr.ht/~scoopta/wofi) |
| 🖥️ Terminal | [Kitty](https://sw.kovidgoyal.net/kitty/) |
| 🖼️ Wallpaper | [Hyprpaper](https://github.com/hyprwm/hyprpaper) |
| 🔒 Lock Screen | [Hyprlock](https://github.com/hyprwm/hyprlock) |
| 💤 Idle Daemon | [Hypridle](https://github.com/hyprwm/hypridle) |
| 🔔 Notifications | [SwayNotificationCenter](https://github.com/ErikReider/SwayNotificationCenter) |
| 📷 Screenshot | [Grimblast](https://github.com/hyprwm/contrib) |
| 🔊 Audio | [pavucontrol](https://freedesktop.org/software/pulseaudio/pavucontrol/) |
| 💡 Brightness | [brightnessctl](https://github.com/Hummer12007/brightnessctl) |
| 📶 Network | [nm-applet](https://gitlab.gnome.org/GNOME/network-manager-applet) |
| 🔵 Bluetooth | [blueman-applet](https://github.com/blueman-project/blueman) |
| 🔍 Overview | [hyprexpo](https://github.com/hyprwm/hyprland-plugins) |
| 📟 System Info | [Fastfetch](https://github.com/fastfetch-cli/fastfetch) (Samurai ASCII) |
| 🔤 Fonts | JetBrainsMono Nerd Font, JetBrains Mono |

---

## 🚀 Quick Install

Clone the repo and run the installer — it handles everything interactively:

```bash
git clone https://github.com/rhushabhrathod/cyberpunk-samurai-dotfiles
cd cyberpunk-samurai-dotfiles
chmod +x install.sh
./install.sh
```

The installer will ask you:
- **Wofi or Vicinae** as your launcher
- If Vicinae — **COPR or Terra** as the install source
- Your **wallpaper path**

Then it installs all dependencies, symlinks configs, and enables services automatically.

---

## 📦 Manual Dependencies

If you prefer to install everything yourself instead of using the installer:

### 1. Enable RPM Fusion & Hyprland COPR

```bash
# RPM Fusion (free & nonfree)
sudo dnf install -y \
  https://mirrors.rpmfusion.org/free/fedora/rpmfusion-free-release-$(rpm -E %fedora).noarch.rpm \
  https://mirrors.rpmfusion.org/nonfree/fedora/rpmfusion-nonfree-release-$(rpm -E %fedora).noarch.rpm

# Hyprland COPR
sudo dnf copr enable -y solopasha/hyprland
```

### 2. Hyprland Ecosystem

```bash
sudo dnf install -y \
  hyprland \
  hyprpaper \
  hypridle \
  hyprlock \
  xdg-desktop-portal-hyprland
```

### 3. Hyprexpo (workspace overview plugin)

```bash
# Install build dependencies
sudo dnf install -y hyprland-devel cpio cmake make meson ninja-build glm-devel

# Add hyprland-plugins repo and enable hyprexpo
hyprpm add https://github.com/hyprwm/hyprland-plugins
hyprpm enable hyprexpo
```

### 4. Status Bar

```bash
sudo dnf install -y waybar
```

### 5. App Launcher

**Option A — Wofi** (simple, no extra repo needed):

```bash
sudo dnf install -y wofi
```

**Option B — Vicinae** (used in this config by default):

Vicinae uses Wofi as a backend, so install Wofi first regardless:

```bash
sudo dnf install -y wofi
```

Then install Vicinae via **COPR**:

```bash
sudo dnf copr enable quadratech188/vicinae
sudo dnf install -y vicinae
```

Or via **Terra**:

```bash
sudo dnf install -y --nogpgcheck \
  --repofrompath 'terra,https://repos.fyralabs.com/terra$releasever' \
  terra-release
sudo dnf install -y vicinae
```

> If you chose Wofi, edit `~/.config/hypr/hyprland.conf` and change the `$menu` line to:
> ```ini
> $menu = wofi --show drun --sort-order alphabetical
> ```

### 6. Terminal

```bash
sudo dnf install -y kitty
```

### 7. Notifications

```bash
sudo dnf install -y swaync
```

### 8. Screenshot

```bash
# Via dnf
sudo dnf install -y grimblast

# If unavailable, build from source
git clone https://github.com/hyprwm/contrib.git /tmp/hyprwm-contrib
cd /tmp/hyprwm-contrib/grimblast && sudo make install
```

### 9. Audio, Brightness, Network & Bluetooth

```bash
sudo dnf install -y \
  pavucontrol \
  brightnessctl \
  network-manager-applet \
  blueman
```

### 10. Media & Volume

```bash
sudo dnf install -y \
  wireplumber \
  playerctl
```

### 11. System Info

```bash
sudo dnf install -y fastfetch
```

### 12. Fonts

```bash
# JetBrains Mono (base)
sudo dnf install -y jetbrains-mono-fonts

# JetBrainsMono Nerd Font (icons)
mkdir -p ~/.local/share/fonts
wget -q --show-progress \
  https://github.com/ryanoasis/nerd-fonts/releases/latest/download/JetBrainsMono.tar.xz \
  -O /tmp/JetBrainsMono.tar.xz
tar -xf /tmp/JetBrainsMono.tar.xz -C ~/.local/share/fonts/
fc-cache -fv
```

### 13. Utilities

```bash
sudo dnf install -y \
  grim \
  slurp \
  wl-clipboard \
  polkit-gnome \
  qt5ct \
  qt6ct \
  nautilus \
  stow
```

---

## 🔧 Manual Setup (after installing dependencies)

### 1. Stow configs

```bash
stow --target="$HOME" .
```

### 2. Set your wallpaper

Edit `~/.config/hypr/hyprpaper.conf`:

```ini
preload = ~/Pictures/wallpapers/your-wallpaper.png
wallpaper = ,~/Pictures/wallpapers/your-wallpaper.png
```

### 3. Enable idle daemon

```bash
systemctl --user enable --now hypridle.service
```

### 4. Launch Hyprland

Select **Hyprland** from your display manager, or start from TTY:

```bash
Hyprland
```

---

## 📁 File Structure

```
cyberpunk-samurai-dotfiles/
│
├── README.md
├── install.sh
├── .stowrc
│
├── .config/
│   ├── hypr/
│   │   ├── hyprland.conf        # Main WM config
│   │   ├── hypridle.conf        # Idle timeouts & lock trigger
│   │   ├── hyprlock.conf        # Lock screen layout & style
│   │   └── hyprpaper.conf       # Wallpaper config
│   ├── waybar/
│   │   ├── config.jsonc         # Bar modules & layout
│   │   └── style.css            # Bar styling
│   ├── wofi/
│   │   ├── config               # Launcher config
│   │   └── style.css            # Launcher styling
│   ├── kitty/
│   │   └── kitty.conf           # Terminal font & colors
│   ├── swaync/
│   │   ├── config.json          # Notification daemon config
│   │   └── style.css            # Notification styling
│   └── fastfetch/
│       └── config.jsonc         # Samurai ASCII fetch layout
│
└── screenshots/
    ├── desktop.png
    ├── launcher.png
    └── fastfetch.png
```

---

## ⌨️ Keybindings

### 🖥️ Session

| Keybind | Action |
|---------|--------|
| `SUPER + R` | Reload Hyprland config |
| `SUPER + SHIFT + R` | Restart Waybar |
| `SUPER + M` | Exit Hyprland |
| `SUPER + L` | Lock screen (Hyprlock) |

### 🚀 Launch

| Keybind | Action |
|---------|--------|
| `ALT + C` | Open terminal (Kitty) |
| `ALT + Space` | Toggle app launcher |
| `SUPER + E` | Open file manager (Nautilus) |

### 🪟 Windows

| Keybind | Action |
|---------|--------|
| `ALT + Q` | Kill focused window |
| `ALT + \` | Toggle floating |
| `ALT + F` | Fullscreen |
| `ALT + SHIFT + F` | Fullscreen (no gaps) |
| `SUPER + P` | Pseudo-tile |
| `SUPER + J` | Toggle split |
| `SUPER + Tab` | Cycle next window |

### 🧭 Focus & Move

| Keybind | Action |
|---------|--------|
| `ALT + ←/→/↑/↓` | Move focus |
| `SUPER + ←/→/↑/↓` | Move window within workspace |
| `SUPER + SHIFT + ←/→` | Move window to prev/next workspace |
| `CTRL + ALT + ←/→/↑/↓` | Resize window |
| `CTRL + SHIFT + ←/→/↑/↓` | Move floating window |

### 🗂️ Workspaces

| Keybind | Action |
|---------|--------|
| `SUPER + 1–9` | Switch to workspace |
| `ALT + 1–9` | Move window to workspace |
| `SUPER + CTRL + ←/→` | Switch prev/next workspace |
| `SUPER + scroll` | Scroll through workspaces |
| `3-finger swipe ←/→` | Switch workspace (touchpad) |

### 🔮 Scratchpad

| Keybind | Action |
|---------|--------|
| `ALT + Z` | Toggle scratchpad |
| `ALT + SHIFT + Z` | Send window to scratchpad |

### 📷 Screenshot

| Keybind | Action |
|---------|--------|
| `Print` | Capture region → clipboard & file |
| `SHIFT + Print` | Capture fullscreen → clipboard & file |

### 🎵 Media & System

| Keybind | Action |
|---------|--------|
| `XF86AudioRaiseVolume` | Volume +5% |
| `XF86AudioLowerVolume` | Volume -5% |
| `XF86AudioMute` | Toggle mute |
| `XF86AudioMicMute` | Toggle mic mute |
| `XF86MonBrightnessUp` | Brightness +5% |
| `XF86MonBrightnessDown` | Brightness -5% |
| `XF86AudioNext/Prev/Play/Pause` | Media controls |

---

## 🙏 Credits

- [Hyprland](https://hyprland.org/) — the compositor that makes this possible
- [Nerd Fonts](https://www.nerdfonts.com/) — icon & font

---

## 📜 License

MIT — fork it, theme it, make it yours.

---

<div align="center">

**⚔️ The blade is sharp. The rice is cooked. ⚔️**

*Drop a ⭐ if this helped you build your setup.*

</div>
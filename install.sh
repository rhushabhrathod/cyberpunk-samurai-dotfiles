#!/bin/bash

# ============================================================
#  CYBER SAMURAI — Full Installer
# ============================================================

set -e

# ── Colors ───────────────────────────────────────────────
RED='\033[0;31m'
CYAN='\033[0;36m'
BOLD='\033[1m'
RESET='\033[0m'

# ── Banner ───────────────────────────────────────────────
echo -e "${RED}"
cat << 'EOF'
  ██████╗██╗   ██╗██████╗ ███████╗██████╗
 ██╔════╝╚██╗ ██╔╝██╔══██╗██╔════╝██╔══██╗
 ██║      ╚████╔╝ ██████╔╝█████╗  ██████╔╝
 ██║       ╚██╔╝  ██╔══██╗██╔══╝  ██╔══██╗
 ╚██████╗   ██║   ██████╔╝███████╗██║  ██║
  ╚═════╝   ╚═╝   ╚═════╝ ╚══════╝╚═╝  ╚═╝
EOF
echo -e "${CYAN}        ⚔️  SAMURAI INSTALLER ⚔️${RESET}"
echo -e "${CYAN}  A neon-soaked Hyprland rice for Fedora${RESET}"
echo ""

# ── Confirm ──────────────────────────────────────────────
echo -e "${BOLD}This script will:${RESET}"
echo "  • Enable RPM Fusion & Hyprland COPR"
echo "  • Install all dependencies"
echo "  • Ask which launcher you want (Wofi or Vicinae)"
echo "  • Stow dotfiles into ~/.config"
echo "  • Enable hypridle as a user service"
echo ""
read -rp "$(echo -e ${CYAN}"Proceed? [y/N]: "${RESET})" confirm
[[ "$confirm" =~ ^[Yy]$ ]] || { echo "Aborted."; exit 0; }
echo ""

# ── Launcher choice ──────────────────────────────────────
echo -e "${BOLD}Choose your app launcher:${RESET}"
echo "  1) Wofi    — lightweight built-in Wayland launcher"
echo "  2) Vicinae — custom launcher (installed via COPR or Terra)"
echo ""
read -rp "$(echo -e ${CYAN}"Enter 1 or 2: "${RESET})" launcher_choice

case "$launcher_choice" in
  1) LAUNCHER="wofi" ;;
  2) LAUNCHER="vicinae" ;;
  *) echo "Invalid choice, defaulting to Wofi."; LAUNCHER="wofi" ;;
esac

# ── Vicinae repo choice ──────────────────────────────────
if [[ "$LAUNCHER" == "vicinae" ]]; then
  echo ""
  echo -e "${BOLD}How do you want to install Vicinae?${RESET}"
  echo "  1) COPR  — official Vicinae COPR repo"
  echo "  2) Terra — Fyra Labs Terra repo"
  echo ""
  read -rp "$(echo -e ${CYAN}"Enter 1 or 2: "${RESET})" vicinae_repo_choice

  case "$vicinae_repo_choice" in
    1) VICINAE_METHOD="copr" ;;
    2) VICINAE_METHOD="terra" ;;
    *) echo "Invalid choice, defaulting to COPR."; VICINAE_METHOD="copr" ;;
  esac
fi

echo ""
echo -e "${CYAN}→ Launcher selected: ${BOLD}$LAUNCHER${RESET}"
[[ "$LAUNCHER" == "vicinae" ]] && echo -e "${CYAN}→ Install method: ${BOLD}$VICINAE_METHOD${RESET}"
echo ""

# ── Helpers ──────────────────────────────────────────────
step() { echo -e "\n${CYAN}→ $1...${RESET}"; }
ok()   { echo -e "${RED}  ✔ $1${RESET}"; }

# ── RPM Fusion ───────────────────────────────────────────
step "Enabling RPM Fusion"
sudo dnf install -y \
  https://mirrors.rpmfusion.org/free/fedora/rpmfusion-free-release-$(rpm -E %fedora).noarch.rpm \
  https://mirrors.rpmfusion.org/nonfree/fedora/rpmfusion-nonfree-release-$(rpm -E %fedora).noarch.rpm
ok "RPM Fusion enabled"

# ── Hyprland COPR ────────────────────────────────────────
step "Enabling Hyprland COPR"
sudo dnf copr enable -y solopasha/hyprland
ok "Hyprland COPR enabled"

# ── Hyprland Ecosystem ───────────────────────────────────
step "Installing Hyprland ecosystem"
sudo dnf install -y \
  hyprland \
  hyprpaper \
  hypridle \
  hyprlock \
  xdg-desktop-portal-hyprland
ok "Hyprland ecosystem installed"

# ── Waybar ───────────────────────────────────────────────
step "Installing Waybar"
sudo dnf install -y waybar
ok "Waybar installed"

# ── Launcher ─────────────────────────────────────────────
if [[ "$LAUNCHER" == "wofi" ]]; then
  step "Installing Wofi"
  sudo dnf install -y wofi
  ok "Wofi installed"

else
  # Always install Wofi as Vicinae's backend
  step "Installing Wofi (Vicinae backend)"
  sudo dnf install -y wofi
  ok "Wofi installed"

  if [[ "$VICINAE_METHOD" == "copr" ]]; then
    step "Enabling Vicinae COPR and installing Vicinae"
    sudo dnf copr enable -y quadratech188/vicinae
    sudo dnf install -y vicinae
    ok "Vicinae installed via COPR"

  else
    step "Enabling Terra repo and installing Vicinae"
    sudo dnf install -y --nogpgcheck \
      --repofrompath "terra,https://repos.fyralabs.com/terra\$releasever" \
      terra-release
    sudo dnf install -y vicinae
    ok "Vicinae installed via Terra"
  fi
fi

# ── Kitty ────────────────────────────────────────────────
step "Installing Kitty terminal"
sudo dnf install -y kitty
ok "Kitty installed"

# ── SwayNC ───────────────────────────────────────────────
step "Installing SwayNotificationCenter"
sudo dnf install -y swaync
ok "SwayNC installed"

# ── Grimblast ────────────────────────────────────────────
step "Installing Grimblast"
if ! sudo dnf install -y grimblast 2>/dev/null; then
  echo "  Not in repos — building from source..."
  sudo dnf install -y make gcc
  git clone https://github.com/hyprwm/contrib.git /tmp/hyprwm-contrib
  cd /tmp/hyprwm-contrib/grimblast && sudo make install && cd -
fi
ok "Grimblast installed"

# ── System Utilities ─────────────────────────────────────
step "Installing system utilities (audio, brightness, network, bluetooth)"
sudo dnf install -y \
  pavucontrol \
  brightnessctl \
  network-manager-applet \
  blueman
ok "System utilities installed"

# ── Media & Volume ───────────────────────────────────────
step "Installing media & volume dependencies"
sudo dnf install -y \
  wireplumber \
  playerctl
ok "Media dependencies installed"

# ── Fastfetch ────────────────────────────────────────────
step "Installing Fastfetch"
sudo dnf install -y fastfetch
ok "Fastfetch installed"

# ── Wayland Utilities ────────────────────────────────────
step "Installing Wayland utilities"
sudo dnf install -y \
  grim \
  slurp \
  wl-clipboard \
  polkit-gnome \
  qt5ct \
  qt6ct \
  nautilus \
  stow
ok "Utilities installed"

# ── Fonts ────────────────────────────────────────────────
step "Installing JetBrains Mono"
sudo dnf install -y jetbrains-mono-fonts
ok "JetBrains Mono installed"

step "Installing JetBrainsMono Nerd Font"
mkdir -p ~/.local/share/fonts
wget -q --show-progress \
  https://github.com/ryanoasis/nerd-fonts/releases/latest/download/JetBrainsMono.tar.xz \
  -O /tmp/JetBrainsMono.tar.xz
tar -xf /tmp/JetBrainsMono.tar.xz -C ~/.local/share/fonts/
fc-cache -fv
ok "JetBrainsMono Nerd Font installed"

# ── Patch hyprland.conf for launcher ─────────────────────
HYPR_CONF=".config/hypr/hyprland.conf"

if [[ "$LAUNCHER" == "wofi" ]]; then
  step "Patching hyprland.conf — setting launcher to Wofi"
  sed -i 's|^\$menu = .*|\$menu = wofi --show drun --sort-order alphabetical|' "$HYPR_CONF"
  ok "hyprland.conf patched for Wofi"
else
  step "Keeping hyprland.conf launcher as Vicinae"
  ok "No patch needed"
fi

# ── Stow dotfiles ────────────────────────────────────────
step "Stowing dotfiles into \$HOME"
stow --target="$HOME" .
ok "Dotfiles symlinked to ~/.config"

# ── Wallpaper prompt ─────────────────────────────────────
echo ""
echo -e "${BOLD}Set your wallpaper:${RESET}"
read -rp "$(echo -e ${CYAN}"Enter full path to wallpaper (leave blank to skip): "${RESET})" wallpaper_path

if [[ -n "$wallpaper_path" ]]; then
  HYPRPAPER_CONF="$HOME/.config/hypr/hyprpaper.conf"
  cat > "$HYPRPAPER_CONF" << EOF
preload = $wallpaper_path
wallpaper = ,$wallpaper_path
EOF
  ok "hyprpaper.conf updated"
else
  echo "  Skipped — edit ~/.config/hypr/hyprpaper.conf manually later."
fi

# ── Hypridle service ─────────────────────────────────────
step "Enabling hypridle user service"
systemctl --user enable --now hypridle.service
ok "hypridle enabled and running"

# ── Done ─────────────────────────────────────────────────
echo ""
echo -e "${RED}╔══════════════════════════════════════════╗${RESET}"
echo -e "${RED}║${CYAN}      ⚔️  Installation complete! ⚔️        ${RED}║${RESET}"
echo -e "${RED}╚══════════════════════════════════════════╝${RESET}"
echo ""
echo -e "  ${BOLD}Launcher :${RESET}  $LAUNCHER"
[[ "$LAUNCHER" == "vicinae" ]] && echo -e "  ${BOLD}Installed via :${RESET}  $VICINAE_METHOD"
echo -e "  ${BOLD}Configs  :${RESET}  symlinked → ~/.config"
echo -e "  ${BOLD}Service  :${RESET}  hypridle running"
echo ""
echo -e "  ${CYAN}→ Log out and select Hyprland from your display manager.${RESET}"
echo -e "  ${CYAN}→ Or launch from TTY with: ${BOLD}Hyprland${RESET}"
echo ""
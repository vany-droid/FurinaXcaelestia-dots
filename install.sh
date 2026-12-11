#!/usr/bin/env bash
set -e

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TARGET_HOME="$HOME"

if ! command -v gum &> /dev/null; then
echo "Установка gum для интерактивного интерфейса..."
sudo pacman -S --needed --noconfirm gum
fi

clear
gum style \
  --foreground 111 --border-foreground 117 --border double \
  --align center --width 62 --margin "1 2" --padding "1 2" \
  "✦ FURINA × CAELESTIA DOTFILES ✦" \
  "Tokyo Night Rice for Arch Linux & Hyprland"

CHOICES=$(gum choose --no-limit --selected="Core Packages & Configs,Wallpapers & SDDM Theme,Vesktop Tokyo Night Theme,System Optimizations (zram/VA-API)" \
  --header "Выберите компоненты для установки (Пробел — выбрать, Enter — старт):" \
  "Core Packages & Configs" \
  "Wallpapers & SDDM Theme" \
  "Vesktop Tokyo Night Theme" \
  "System Optimizations (zram/VA-API)")

TMP_DIR=$(mktemp -d)
cp -r "$REPO_DIR"/* "$TMP_DIR"/
find "$TMP_DIR" -type f -exec sed -i "s|__USER_HOME__|$TARGET_HOME|g" {} +

if [[ "$CHOICES" == *"Core Packages & Configs"* ]]; then
gum style --foreground 117 "→ Установка основных пакетов (pacman)..."
sudo pacman -S --needed --noconfirm \
    firefox kitty fish starship fastfetch btop pcmanfm-qt lxqt-archiver \
    qt6ct qt6-svg qt6-virtualkeyboard qt6-multimedia-ffmpeg \
    mpvpaper grim slurp wl-clipboard imv bluez bluez-utils libva-utils

if command -v yay &> /dev/null; then
gum style --foreground 117 "→ Установка AUR-пакетов (yay)..."
yay -S --needed --noconfirm quickshell-git caelestia-shell candy-icons-git yamusic-rs-bin
fi

gum style --foreground 117 "→ Копирование конфигураций в ~/.config..."
mkdir -p "$TARGET_HOME/.config" "$TARGET_HOME/.local/bin" "$TARGET_HOME/.local/share/applications" "$TARGET_HOME/.config/systemd/user"
cp -r "$TMP_DIR/config/"* "$TARGET_HOME/.config/"
cp -r "$TMP_DIR/local-bin/"* "$TARGET_HOME/.local/bin/" 2>/dev/null || true
cp -r "$TMP_DIR/applications/"* "$TARGET_HOME/.local/share/applications/" 2>/dev/null || true
cp -r "$TMP_DIR/systemd/"* "$TARGET_HOME/.config/systemd/user/" 2>/dev/null || true
chmod +x "$TARGET_HOME/.local/bin/"* 2>/dev/null || true

if [ -d /etc/xdg/quickshell/caelestia ]; then
sudo cp "$TMP_DIR/system/NotifData.qml" /etc/xdg/quickshell/caelestia/services/NotifData.qml
    sudo cp "$TMP_DIR/system/Picker.qml" /etc/xdg/quickshell/caelestia/modules/areapicker/Picker.qml
sudo cp "$TMP_DIR/system/User.qml" /etc/xdg/quickshell/caelestia/modules/dashboard/dash/User.qml
fi
fi

if [[ "$CHOICES" == *"Wallpapers & SDDM Theme"* ]]; then
gum style --foreground 117 "→ Установка обоев и темы SDDM..."
mkdir -p "$TARGET_HOME/Pictures/Wallpapers"
cp -r "$TMP_DIR/wallpapers/"* "$TARGET_HOME/Pictures/Wallpapers/" 2>/dev/null || true

sudo pacman -S --needed --noconfirm sddm
if command -v yay &> /dev/null; then
yay -S --needed --noconfirm sddm-astronaut-theme
fi

if [ -d /usr/share/sddm/themes/sddm-astronaut-theme ]; then
sudo cp "$TMP_DIR/system/sddm.conf" /etc/sddm.conf
sudo sed -i "s|^ConfigFile=.*|ConfigFile=Themes/hyprland_kath.conf|" /usr/share/sddm/themes/sddm-astronaut-theme/metadata.desktop
sudo cp "$TMP_DIR/system/hyprland_kath.conf" /usr/share/sddm/themes/sddm-astronaut-theme/Themes/hyprland_kath.conf
if [ -f "$TMP_DIR/wallpapers/furina.jpg" ]; then
sudo cp "$TMP_DIR/wallpapers/furina.jpg" /usr/share/sddm/themes/sddm-astronaut-theme/Backgrounds/furina.jpg
sudo sed -i "s|^Background=.*|Background=\"Backgrounds/furina.jpg\"|" /usr/share/sddm/themes/sddm-astronaut-theme/Themes/hyprland_kath.conf
fi
fi
sudo systemctl mask gdm 2>/dev/null || true
sudo systemctl enable --force sddm
fi

if [[ "$CHOICES" == *"Vesktop Tokyo Night Theme"* ]]; then
gum style --foreground 117 "→ Применение темы Tokyo Night для Vesktop..."
mkdir -p "$TARGET_HOME/.config/vesktop/settings" "$TARGET_HOME/.config/vesktop/themes"
cp "$TMP_DIR/extras/vesktop/quickCss.css" "$TARGET_HOME/.config/vesktop/settings/quickCss.css" 2>/dev/null || true
  cp "$TMP_DIR/extras/vesktop/vesktop-flags.conf" "$TARGET_HOME/.config/vesktop-flags.conf" 2>/dev/null || true
  cp "$TMP_DIR/extras/vesktop/vesktop-flags.conf" "$TARGET_HOME/.config/electron-flags.conf" 2>/dev/null || true
cp -r "$TMP_DIR/extras/vesktop/themes/"* "$TARGET_HOME/.config/vesktop/themes/" 2>/dev/null || true
fi

if [[ "$CHOICES" == *"System Optimizations (zram/VA-API)"* ]]; then
gum style --foreground 117 "→ Настройка zram, earlyoom и ananicy-cpp..."
sudo pacman -S --needed --noconfirm zram-generator earlyoom pacman-contrib
if command -v yay &> /dev/null; then
yay -S --needed --noconfirm ananicy-cpp cachyos-ananicy-rules-git
sudo systemctl enable --now ananicy-cpp 2>/dev/null || true
fi
printf "%s\n" "[zram0]" "zram-size = ram" "compression-algorithm = zstd" | sudo tee /etc/systemd/zram-generator.conf > /dev/null
printf "%s\n" "vm.swappiness = 150" "vm.page-cluster = 0" | sudo tee /etc/sysctl.d/99-zram-opt.conf > /dev/null
sudo sysctl --system > /dev/null
sudo mkdir -p /etc/systemd/system/paccache.timer.d /etc/systemd/system/paccache.service.d
  printf "%s
" "[Timer]" "OnCalendar=" "OnUnitActiveSec=3d" "Persistent=true" | sudo tee /etc/systemd/system/paccache.timer.d/override.conf > /dev/null
  printf "%s
" "[Service]" "ExecStart=" "ExecStart=/usr/bin/paccache -rk1" "ExecStart=/usr/bin/paccache -ruk0" | sudo tee /etc/systemd/system/paccache.service.d/override.conf > /dev/null
  sudo systemctl daemon-reload
  sudo systemctl enable --now bluetooth earlyoom paccache.timer
  FF_DIR=$(find "$TARGET_HOME/.config/mozilla/firefox" -maxdepth 1 -name "*.default-release" 2>/dev/null | head -n 1)
  if [ -n "$FF_DIR" ] && [ -f "$TMP_DIR/extras/firefox/user.js" ]; then
    cp "$TMP_DIR/extras/firefox/user.js" "$FF_DIR/user.js"
  fi
fi

rm -rf "$TMP_DIR"
update-desktop-database "$TARGET_HOME/.local/share/applications/" 2>/dev/null || true

gum style \
  --foreground 114 --border-foreground 114 --border rounded \
  --align center --width 62 --margin "1 2" --padding "1 2" \
  "✔ Установка завершена успешно!" \
  "Выполните reboot, чтобы применить все изменения."

#!/usr/bin/env bash
set -e

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TARGET_HOME="$HOME"

echo "=== 1. Установка пакетов через pacman ==="
sudo pacman -S --needed --noconfirm kitty fish starship fastfetch btop pcmanfm-qt lxqt-archiver qt6ct qt6-svg qt6-virtualkeyboard qt6-multimedia-ffmpeg sddm mpvpaper grim slurp wl-clipboard imv zram-generator earlyoom pacman-contrib libva-utils bluez bluez-utils

if command -v yay &> /dev/null; then
  echo "=== 2. Установка AUR-пакетов через yay ==="
  yay -S --needed --noconfirm quickshell-git caelestia-shell sddm-astronaut-theme candy-icons-git ananicy-cpp cachyos-ananicy-rules-git
fi

echo "=== 3. Подготовка конфигов под пользователя $USER ==="
TMP_DIR=$(mktemp -d)
cp -r "$REPO_DIR"/* "$TMP_DIR"/
find "$TMP_DIR" -type f -exec sed -i "s|__USER_HOME__|$TARGET_HOME|g" {} +

mkdir -p "$TARGET_HOME/.config" "$TARGET_HOME/.local/bin" "$TARGET_HOME/.local/share/applications" "$TARGET_HOME/.config/systemd/user"
cp -r "$TMP_DIR/config/"* "$TARGET_HOME/.config/"
cp -r "$TMP_DIR/local-bin/"* "$TARGET_HOME/.local/bin/" 2>/dev/null || true
cp -r "$TMP_DIR/applications/"* "$TARGET_HOME/.local/share/applications/" 2>/dev/null || true
cp -r "$TMP_DIR/systemd/"* "$TARGET_HOME/.config/systemd/user/" 2>/dev/null || true
chmod +x "$TARGET_HOME/.local/bin/"* 2>/dev/null || true

echo "=== 4. Применение системных патчей (QML, SDDM, zram, sysctl) ==="
if [ -d /etc/xdg/quickshell/caelestia ]; then
  sudo cp "$TMP_DIR/system/NotifData.qml" /etc/xdg/quickshell/caelestia/services/NotifData.qml
  sudo cp "$TMP_DIR/system/User.qml" /etc/xdg/quickshell/caelestia/modules/dashboard/dash/User.qml
fi

if [ -f "$TMP_DIR/system/sddm.conf" ]; then
  sudo cp "$TMP_DIR/system/sddm.conf" /etc/sddm.conf
fi
if [ -d /usr/share/sddm/themes/sddm-astronaut-theme ]; then
  sudo sed -i 's|^ConfigFile=.*|ConfigFile=Themes/hyprland_kath.conf|' /usr/share/sddm/themes/sddm-astronaut-theme/metadata.desktop
  sudo cp "$TMP_DIR/system/hyprland_kath.conf" /usr/share/sddm/themes/sddm-astronaut-theme/Themes/hyprland_kath.conf
fi

printf "%s\n" "[zram0]" "zram-size = ram" "compression-algorithm = zstd" | sudo tee /etc/systemd/zram-generator.conf > /dev/null
printf "%s\n" "vm.swappiness = 150" "vm.page-cluster = 0" | sudo tee /etc/sysctl.d/99-zram-opt.conf > /dev/null
sudo sysctl --system > /dev/null

echo "=== 5. Включение служб ==="
sudo systemctl mask gdm 2>/dev/null || true
sudo systemctl enable --force sddm
sudo systemctl enable --now bluetooth earlyoom paccache.timer
sudo systemctl enable --now ananicy-cpp 2>/dev/null || true
systemctl --user daemon-reload

rm -rf "$TMP_DIR"
update-desktop-database "$TARGET_HOME/.local/share/applications/" 2>/dev/null || true
echo "=== Готово! Перезагрузите систему (reboot). ==="

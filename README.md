<div align="center">

# 💧 Furina × Caelestia — Tokyo Night Dotfiles

**Минималистичная и оптимизированная сборка Arch Linux + Hyprland + Caelestia Shell в палитре Tokyo Night**

![Desktop Preview](assets/desktop.png)

</div>

---

## ✨ Особенности сборки
- **Окружение и панель:** `Hyprland` + `Caelestia Shell` (Quickshell) с кастомным статусом дашборда (`Fontaine • Hydro`), виджетом погоды и быстрыми уведомлениями (`1.2s`).
- **Экран входа:** `SDDM` с темой `sddm-astronaut-theme` (`hyprland_kath`) и статичным фоном Фурины.
- **Живые обои:** `mpvpaper` с аппаратным декодированием `VA-API`.
- **Терминал и CLI:** прозрачный `Kitty` (`background_opacity 0.85`), `Fish`, `Starship`, `Fastfetch`, `Btop` (Tokyo Night).
- **Проводник и приложения:** лёгкий `PCManFM-Qt` с иконками `Candy Icons` и кастомным QSS-стилем + тема Tokyo Night для `Vesktop`.
- **Оптимизация под ноутбуки (AMD Vega / 8 ГБ ОЗУ):** `zram` (`zstd` 1:1), `vm.swappiness=150`, `ananicy-cpp`, `earlyoom`, аппаратное декодирование видео VA-API.

---

## 🖼️ Скриншоты

| Дашборд и файловый менеджер |
| :---: |
| ![Dashboard & PCManFM](assets/dashboard.png) |

---

## ⌨️ Основные горячие клавиши

| Комбинация | Действие |
| :--- | :--- |
| `Super + Enter` | Открыть терминал (`Kitty`) |
| `Super + E` | Файловый менеджер (`PCManFM-Qt` + Candy Icons) |
| `Super + Y` | Яндекс Музыка (`yamusic-rs`) |
| `PrtScr` | Скриншот области экрана (`Caelestia`) |
| `Super + Q` | Закрыть активное окно |

---

## 🚀 Быстрая установка
Установщик использует интерактивное меню `gum` и автоматически адаптирует все пути под вашего пользователя:

```bash
git clone https://github.com
cd FurinaXcaelestia-dots
./install.sh
```

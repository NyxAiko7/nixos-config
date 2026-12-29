# Шрифты, темы оформления и nwg-look (без KDE/Breeze)
{ pkgs, ... }:

{
  # Шрифты:
  #  - JetBrains Mono — polybar, rofi
  #  - Symbols Nerd Font Mono — иконки в polybar
  #  - Noto Sans — интерфейс GTK
  fonts.packages = with pkgs; [
    jetbrains-mono
    nerd-fonts.symbols-only
    noto-fonts
    noto-fonts-color-emoji
  ];

  environment.systemPackages = with pkgs; [
    # Иконки: Papirus-Dark (указан в rofi), Adwaita — базовые иконки/курсоры GTK
    papirus-icon-theme
    adwaita-icon-theme

    # Тема GTK3 в стиле GNOME/libadwaita (для Nautilus и GTK3-приложений)
    adw-gtk3

    # Тема курсора
    bibata-cursors

    # Настройка GTK-тем, иконок, курсоров и шрифтов
    nwg-look
  ];
}

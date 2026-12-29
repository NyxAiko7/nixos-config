{ config, pkgs, ... }:

{
  services.xserver = {
    enable = true;
    desktopManager.xterm.enable = false;

    windowManager.bspwm = {
      enable = true;
      configFile = "/home/aiko/.config/bspwm/bspwmrc";
      sxhkd.configFile = "/home/aiko/.config/sxhkd/sxhkdrc";
    };
  };

  services.displayManager.defaultSession = "none+bspwm";

  # Экран блокировки: i3lock-color + PAM-сервис (pam_start("i3lock", ...)).
  programs.i3lock = {
    enable = true;
    package = pkgs.i3lock-color;
  };

  environment.systemPackages = with pkgs; [
    git
    sxhkd
    # Базовые утилиты для окружения:
     alacritty
     rofi
     brightnessctl
     # polybar из nixpkgs собран без pulseaudio — пересобираем с поддержкой
     (polybar.override { pulseSupport = true; })
     picom
     xwallpaper
     # Звук: pactl (клиент PipeWire-Pulse), микшер и ALSA-утилиты
     pulseaudio
     pavucontrol
     alsa-utils
     # Экран блокировки (lock.sh: фон + xss-lock/xidlehook + i3lock-color)
     imagemagick
     xss-lock
     xidlehook
  ];
}

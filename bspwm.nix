{ config, pkgs, ... }:

{
  services.xserver = {
    enable = true;
    desktopManager.xterm.enable = false;
    displayManager.defaultSession = "none+bspwm";

    windowManager.bspwm = {
      enable = true;
      configFile = "/home/aiko/.config/bspwm/bspwmrc";
      sxhkd.configFile = "/home/aiko/.config/sxhkd/sxhkdrc";
    };
  };

  environment.systemPackages = with pkgs; [
    git
    sxhkd
    # Базовые утилиты для окружения:
     alacritty
     rofi
     # polybar из nixpkgs собран без pulseaudio — пересобираем с поддержкой
     (polybar.override { pulseSupport = true; })
     picom
     xwallpaper
     # Звук: pactl (клиент PipeWire-Pulse), микшер и ALSA-утилиты
     pulseaudio
     pavucontrol
     alsa-utils
  ];
}

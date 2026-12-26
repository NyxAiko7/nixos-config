{ config, lib, pkgs, ... }:

{
  # Служба работы со сканером отпечатков
  services.fprintd.enable = true;

  # Включаем отпечаток в PAM для SDDM, login и sudo
  security.pam.services = {
    login.fprintAuth = true;
    sddm.fprintAuth = true;
    sudo.fprintAuth = true;
    # Раскомментируй, если используешь экран блокировки KDE Plasma:
    # kde.fprintAuth = true;
  };
}

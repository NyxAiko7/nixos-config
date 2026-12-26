# Файловый менеджер Nautilus (GNOME Files)
{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    nautilus
  ];

  # GVFS: корзина, сеть, сменные диски (сам включает udisks2 и fuse)
  services.gvfs.enable = true;

  # Сохранение настроек GTK/GNOME-приложений
  programs.dconf.enable = true;

  # Обычные папки открываются в Nautilus по умолчанию
  xdg.mime.defaultApplications = {
    "inode/directory" = "org.gnome.Nautilus.desktop";
  };
}

{ pkgs, ... }:

{
  # Загрузчик Limine (EFI).
  boot.loader.systemd-boot.enable = false;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.loader.limine = {
    enable = true;
    maxGenerations = 32;
    style = {
      wallpaperStyle = "stretched";
      backdrop = "0f0b14";
      interface = {
        branding = "NixOS";
        brandingColor = "d48ac0";
      };
      graphicalTerminal = {
        palette = "1a1420;e06c75;b7c47a;e0c080;8a7abf;d48ac0;c08ab0;d8ced8";
        brightPalette = "4a3f55;e88a92;c8d88a;ecd8a0;a896d0;e8a8d8;d8a8c8;f0e8f0";
        foreground = "e8dce8";
        background = "d80f0b14";
        brightForeground = "f0e8f0";
        margin = 60;
        marginGradient = 0;
      };
    };
  };

  # Свежее ядро.
  boot.kernelPackages = pkgs.linuxPackages_latest;

  # Очищать /tmp при загрузке.
  boot.tmp.cleanOnBoot = true;
}

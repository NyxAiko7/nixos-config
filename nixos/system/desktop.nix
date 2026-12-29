{ ... }:

{
  # X11 и экранный менеджер.
  services.xserver.enable = true;
  services.displayManager.sddm.enable = true;

  # Раскладка клавиатуры X11.
  services.xserver.xkb = {
    layout = "us";
    variant = "";
  };

  # services.desktopManager.plasma6.enable = true;
}

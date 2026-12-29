{ pkgs, ... }:

{
  # XDG portals (useful for Flatpak and desktop integration).
  xdg.portal = {
    enable = true;
    extraPortals = [ pkgs.xdg-desktop-portal-gtk ];
    config.common.default = "gtk";
  };
}

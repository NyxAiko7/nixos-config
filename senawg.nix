{ pkgs, ... }:

let
  senawgEnv = pkgs.buildFHSEnv {
    name = "senawg-env";
    targetPkgs = pkgs: with pkgs; [
      libglvnd
      alsa-lib
      at-spi2-atk
      at-spi2-core
      atk
      cairo
      cups
      dbus
      expat
      glib
      gtk3
      libdrm
      libgbm
      libxkbcommon
      nspr
      nss
      pango
      systemd
      libx11
      libxcomposite
      libxdamage
      libxext
      libxfixes
      libxrandr
      libxcb
      bash
      coreutils
      gnutar
      gzip
      which
    ];
    runScript = "bash";
    unshareUser = false;
    privateTmp = false;
  };
in
{
  environment.systemPackages = [ senawgEnv ];
}

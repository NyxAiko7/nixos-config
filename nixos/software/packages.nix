{ pkgs, ... }:

{
  # Общие пользовательские пакеты.
  environment.systemPackages = with pkgs; [
    vim # Do not forget to add an editor to edit configuration.nix! The Nano editor is also installed by default.
    vesktop
    obsidian
    libreoffice
    qbittorrent
    zed-editor
    wget
    opencode
    telegram-desktop
    fluffychat
    polkit_gnome
    btop
    fastfetch
    feh

    # Графический клиент MySQL
    dbeaver-bin

    # Notifications
    dunst
    libnotify

    # Screenshots
    flameshot
  ];

  # Polkit-агент (для графических запросов прав).
  systemd.user.services.polkit-gnome-authentication-agent-1 = {
    description = "polkit-gnome-authentication-agent-1";
    wantedBy = [ "graphical-session.target" ];
    wants = [ "graphical-session.target" ];
    after = [ "graphical-session.target" ];
    serviceConfig = {
      Type = "simple";
      ExecStart = "${pkgs.polkit_gnome}/libexec/polkit-gnome-authentication-agent-1";
      Restart = "on-failure";
      RestartSec = 1;
      TimeoutStopSec = 10;
    };
  };
}

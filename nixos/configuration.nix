# Edit this configuration file to define what should be installed on
# your system. Help is available in the configuration.nix(5) man page, on
# https://search.nixos.org/options and in the NixOS manual (`nixos-help`).

{ config, pkgs, ... }:

{
  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
      ./bspwm.nix
      ./nix-ld.nix
      ./senawg.nix
      ./mysql.nix
      ./themes.nix
      ./nautilus.nix
      ./fingerprint.nix
      ./silent-sddm.nix
      ./tlp.nix
      ./xlibre.nix
    ];

  # Use the Limine EFI boot loader.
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

  # Use latest kernel.
  boot.kernelPackages = pkgs.linuxPackages_latest;

  # Clean /tmp on boot.
  boot.tmp.cleanOnBoot = true;

  networking.hostName = "nixos"; # Define your hostname.
  # networking.wireless.enable = true;  # Enables wireless support via wpa_supplicant.

  # Configure network proxy if necessary
  # networking.proxy.default = "http://user:password@proxy:port/";
  # networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";

  # Enable networking
  networking.networkmanager.enable = true;

  # Set your time zone.
  time.timeZone = "Europe/Moscow";

  # Select internationalisation properties.
  i18n.defaultLocale = "en_US.UTF-8";

  i18n.extraLocaleSettings = {
    LC_ADDRESS = "ru_RU.UTF-8";
    LC_IDENTIFICATION = "ru_RU.UTF-8";
    LC_MEASUREMENT = "ru_RU.UTF-8";
    LC_MONETARY = "ru_RU.UTF-8";
    LC_NAME = "ru_RU.UTF-8";
    LC_NUMERIC = "ru_RU.UTF-8";
    LC_PAPER = "ru_RU.UTF-8";
    LC_TELEPHONE = "ru_RU.UTF-8";
    LC_TIME = "ru_RU.UTF-8";
  };
  





  # Enable the X11 windowing system.
  # You can disable this if you're only using the Wayland session.
  services.xserver.enable = true;

  # Enable the KDE Plasma Desktop Environment.
  services.displayManager.sddm.enable = true;
 # services.desktopManager.plasma6.enable = true;

  # Configure keymap in X11
  services.xserver.xkb = {
    layout = "us";
    variant = "";
  };

  # Enable CUPS to print documents.
  services.printing.enable = true;

  # Enable sound with pipewire.
  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    # If you want to use JACK applications, uncomment this
    # jack.enable = true;
  };

  # Enable touchpad support (enabled default in most desktopManager).
  # services.libinput.enable = true;

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users."aiko" = {
    isNormalUser = true;
    description = "aiko";
    extraGroups = [ "networkmanager" "wheel" "libvirtd" "kvm" ];
    shell = pkgs.fish;
    packages = with pkgs; [
      kdePackages.kate
    #  thunderbird
    ];
  };

  # Install fish shell.
  programs.fish.enable = true;

  # Podman (Docker-compatible).
  virtualisation.podman = {
    enable = true;
    dockerCompat = true;
  };

  # Steam.
  programs.steam.enable = true;

  # Virtualization (virt-manager / libvirt / QEMU) for Linux & Windows VMs.
  virtualisation.libvirtd = {
    enable = true;
    qemu = {
      swtpm.enable = true;
    };
  };
  programs.virt-manager.enable = true;
  virtualisation.spiceUSBRedirection.enable = true;

  # Bluetooth.
  hardware.bluetooth.enable = true;
  hardware.bluetooth.powerOnBoot = true;
  services.blueman.enable = true;

  # Install firefox.
  programs.firefox = {
    enable = true;
    policies = {
      DisableTelemetry = true;
      DisableFirefoxStudies = true;
      DisablePocket = true;
      DontCheckDefaultBrowser = true;
      OfferToSaveLogins = false; # Bitwarden is used instead

      Preferences = {
        "browser.uidensity" = { Value = 1; Status = "default"; }; # compact UI
        "browser.compactmode.show" = { Value = true; Status = "default"; };
        "browser.tabs.inTitlebar" = { Value = 0; Status = "default"; }; # better for bspwm
        "toolkit.legacyUserProfileCustomizations.stylesheets" = { Value = true; Status = "default"; };
        "svg.context-properties.content.enabled" = { Value = true; Status = "default"; };
        "sidebar.verticalTabs" = { Value = false; Status = "default"; }; # use Sidebery instead
        "browser.startup.page" = { Value = 3; Status = "default"; }; # restore session
      };

      ExtensionSettings = {
        # uBlock Origin
        "uBlock0@raymondhill.net" = {
          install_url = "https://addons.mozilla.org/firefox/downloads/latest/ublock-origin/latest.xpi";
          installation_mode = "force_installed";
        };

        # Bitwarden
        "{446900e4-71c2-419f-a6a7-df9c091e268b}" = {
          install_url = "https://addons.mozilla.org/firefox/downloads/latest/bitwarden-password-manager/latest.xpi";
          installation_mode = "force_installed";
        };

        # Dark Reader
        "addon@darkreader.org" = {
          install_url = "https://addons.mozilla.org/firefox/downloads/latest/darkreader/latest.xpi";
          installation_mode = "force_installed";
        };

        # SponsorBlock
        "sponsorBlocker@ajay.app" = {
          install_url = "https://addons.mozilla.org/firefox/downloads/latest/sponsorblock/latest.xpi";
          installation_mode = "force_installed";
        };

        # TWP (Translate Web Pages)
        "{036a55b4-5e72-4d05-a06c-cba2dfcc134a}" = {
          install_url = "https://addons.mozilla.org/firefox/downloads/latest/traduzir-paginas-web/latest.xpi";
          installation_mode = "force_installed";
        };

        # Sidebery (vertical tabs / Zen-like sidebar)
        "{3c078156-979c-498b-8990-85f7987dd929}" = {
          install_url = "https://addons.mozilla.org/firefox/downloads/latest/sidebery/latest.xpi";
          installation_mode = "force_installed";
        };
      };
    };
  };

  # Thunderbird.
  programs.thunderbird = {
    enable = true;
    policies = {
      DisableTelemetry = true;
      DisableAppUpdate = true; # updates are managed by NixOS
      DontCheckDefaultClient = true;

      Preferences = {
        "mail.uidensity" = { Value = 1; Status = "default"; }; # compact UI
        "mailnews.start_page.enabled" = { Value = false; Status = "default"; }; # no start page
        "mail.tabs.drawInTitlebar" = { Value = false; Status = "default"; }; # better for bspwm
        "calendar.ui.version" = { Value = 3; Status = "default"; };
        "mail.biff.play_sound" = { Value = true; Status = "default"; };
        "mail.shell.checkDefaultClient" = { Value = false; Status = "locked"; };
      };

      ExtensionSettings = {
        # Russian language pack
        "langpack-ru@thunderbird.mozilla.org" = {
          installation_mode = "force_installed";
          install_url = "https://addons.thunderbird.net/thunderbird/downloads/latest/russian-ru-language-pack/latest.xpi";
        };
      };
    };
  };

  # Flatpak.
  services.flatpak.enable = true;

  # AppImage support.
  programs.appimage = {
    enable = true;
    binfmt = true;
  };

  # XDG portals (useful for Flatpak and desktop integration).
  xdg.portal = {
    enable = true;
    extraPortals = [ pkgs.xdg-desktop-portal-gtk ];
    config.common.default = "gtk";
  };

  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;
  security.polkit.enable = true;
  security.polkit.enablePkexecWrapper = true;

  # kde connect
  programs.kdeconnect.enable = true;

  # List packages installed in system profile.
  # You can use https://search.nixos.org/ to find more packages (and options).
   environment.systemPackages = with pkgs; [
     vim # Do not forget to add an editor to edit configuration.nix! The Nano editor is also installed by default.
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

     # Notifications
     dunst
     libnotify

     # Screenshots
     flameshot
   ];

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

  # fluffychatSome programs need SUID wrappers, can be configured further or are
  # started in user sessions.
  # programs.mtr.enable = true;
  # programs.gnupg.agent = {
  #   enable = true;
  #   enableSSHSupport = true;
  # };

  # List services that you want to enable:

  # Enable the OpenSSH daemon.
  # services.openssh.enable = true;

  # Open ports in the firewall.
  # networking.firewall.allowedTCPPorts = [ ... ];
  # networking.firewall.allowedUDPPorts = [ ... ];
  # Or disable the firewall altogether.
  # networking.firewall.enable = false;

  # Copy the NixOS configuration file and link it from the resulting system
  # (/run/current-system/configuration.nix). This is useful in case you
  # accidentally delete configuration.nix.
  # system.copySystemConfiguration = true;

  # This option defines the first version of NixOS you have installed on this particular machine,
  # and is used to maintain compatibility with application data (e.g. databases) created on older NixOS versions.
  #
  # Most users should NEVER change this value after the initial install, for any reason,
  # even if you've upgraded your system to a new NixOS release.
  #
  # This value does NOT affect the Nixpkgs version your packages and OS are pulled from,
  # so changing it will NOT upgrade your system - see https://nixos.org/manual/nixos/stable/#sec-upgrading for how
  # to actually do that.
  #
  # This value being lower than the current NixOS release does NOT mean your system is
  # out of date, out of support, or vulnerable.
  #
  # Do NOT change this value unless you have manually inspected all the changes it would make to your configuration,
  # and migrated your data accordingly.
  #
  # For more information, see `man configuration.nix` or https://nixos.org/manual/nixos/stable/options#opt-system.stateVersion .
  system.stateVersion = "26.11"; # Did you read the comment?

}

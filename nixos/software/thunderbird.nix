{ ... }:

{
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
}

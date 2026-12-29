{ ... }:

{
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
}

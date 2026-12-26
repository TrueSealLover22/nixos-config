{ config, ... }:

{
  programs.firefox = {
    enable = true;

    # Match your existing XDG Firefox directory
    configPath = ".config/mozilla/firefox";

    profiles.default = {
      id = 0;
      name = "default";
      path = "ua02sj03.default";
      isDefault = true;

      settings = {
        # Custom CSS
        "toolkit.legacyUserProfileCustomizations.stylesheets" = true;

        # Startup
        "browser.startup.page" = 0;
        "browser.newtabpage.enabled" = false;

        # Vertical tabs (native, no extension)
        "sidebar.revamp" = true;
        "sidebar.verticalTabs" = true;
        "sidebar.visibility" = "expand-on-hover";
        "sidebar.expandOnHover" = true;
        "sidebar.main.tools" = ""; # no extra icons in the sidebar

        # Minimal UI
        "browser.compactmode.show" = true;
        "browser.uidensity" = 1;
        "browser.ml.chat.enabled" = false;
        "browser.urlbar.suggest.quicksuggest.sponsored" = false;
        "browser.urlbar.suggest.trending" = false;
        "browser.toolbars.bookmarks.visibility" = "never";
        "browser.tabs.closeWindowWithLastTab" = false;

        # Privacy
        "privacy.trackingprotection.enabled" = true;
        "dom.security.https_only_mode" = true;

        # Telemetry
        "datareporting.healthreport.uploadEnabled" = false;
        "toolkit.telemetry.enabled" = false;
      };

      search = {
        force = true;
        default = "ddg";
        privateDefault = "ddg";
      };

      userChrome = ''
        @import url(
          "file://${config.home.homeDirectory}/.config/firefox/matugen.css"
        );

        /* Declutter the toolbar */
        #fxa-toolbar-menu-button,
        #alltabs-button,
        #star-button-box,
        #nav-bar toolbarspring {
          display: none !important;
        }
      '';

      userContent = ''
        * {
          scrollbar-width: thin !important;
        }
      '';
    };
  };
}

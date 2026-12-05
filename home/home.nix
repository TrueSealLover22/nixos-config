{
  config,
  pkgs,
  inputs,
  ...
}:
{
  home.stateVersion = "26.05"; # use the same value as system.stateVersion; don't change it later
  programs.kitty = {
    enable = true;
    font = {
      name = "JetBrainsMono Nerd Font";
      size = 12;
    };
    settings = {
      # --- zenbones-matched grayscale palette ---
      foreground = "#B4BDC3";
      background = "#1C1917";
      selection_foreground = "#1C1917";
      selection_background = "#B4BDC3";
      cursor = "#C4CACF";
      cursor_text_color = "#1C1917";
      url_color = "#949DA3";

      # tabs
      active_tab_foreground = "#1C1917";
      active_tab_background = "#B4BDC3";
      inactive_tab_foreground = "#949DA3";
      inactive_tab_background = "#2A2623";
      tab_bar_background = "#1C1917";

      # borders
      active_border_color = "#B4BDC3";
      inactive_border_color = "#4A4F52";

      # normal
      color0 = "#1C1917";
      color1 = "#8A9196";
      color2 = "#8F969B";
      color3 = "#9AA1A6";
      color4 = "#7E868B";
      color5 = "#949BA0";
      color6 = "#A2A9AE";
      color7 = "#B4BDC3";

      # bright
      color8 = "#4A4F52";
      color9 = "#A0A7AC";
      color10 = "#A8AFB4";
      color11 = "#B4BBC0";
      color12 = "#939BA0";
      color13 = "#AAB1B6";
      color14 = "#BEC5CA";
      color15 = "#DDE2E6";

      # --- general ---
      window_padding_width = 8;
      confirm_os_window_close = 0;
      enable_audio_bell = false;
      cursor_shape = "block";
      cursor_blink_interval = 0;
      tab_bar_style = "fade";
      scrollback_lines = 10000;
    };
    keybindings = {
      "ctrl+shift+enter" = "new_window_with_cwd";
    };
  };

  programs.git = {
    enable = true;
    settings = {
      user.name = "dimorgan";
      user.email = "andiahmadfahryza@gmail.com";
    };
  };

  home.pointerCursor = {
    enable = true;
    name = "Bibata-Modern-Classic";
    package = pkgs.bibata-cursors;
    size = 24;
    gtk.enable = true;
    x11.enable = true;
    hyprcursor.enable = true; # sets HYPRCURSOR_THEME/SIZE for Hyprland
  };

  gtk = {
    enable = true;
    font = {
      name = "Inter";
      size = 11;
      package = pkgs.inter;
    };
    iconTheme = {
      name = "Tela";
      package = pkgs.tela-icon-theme;
    };
  };

  dconf.settings."org/gnome/desktop/interface" = {
    font-name = "Inter 11";
    icon-theme = "Tela";
  };

  qt = {
    enable = true;
    platformTheme.name = "gtk3";
  };

  programs.bash.enable = true;
}

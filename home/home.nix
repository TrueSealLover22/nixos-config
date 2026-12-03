{ pkgs, ... }:
{
  home.stateVersion = "26.05"; # use the same value as system.stateVersion; don't change it later

  programs.kitty = {
    enable = true;
    font = {
      name = "JetBrainsMono Nerd Font";
      size = 12;
    };
    themeFile = "zenwritten_dark"; # any theme from kitty-themes
    settings = {
      background_opacity = "1";
      confirm_os_window_close = 0;
      enable_audio_bell = false;
      scrollback_lines = 10000;
      window_padding_width = 10;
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

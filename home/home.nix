{ pkgs, inputs, ... }:
{
  home.stateVersion = "26.05"; # use the same value as system.stateVersion; don't change it later

  imports = [ inputs.noctalia.homeModules.default ];

  programs.noctalia = {
    enable = true;
    settings = { }; # optional
  };

  programs.kitty = {
    enable = true;
    font = {
      name = "JetBrainsMono Nerd Font";
      size = 12;
    };
    themeFile = "Catppuccin-Mocha"; # any theme from kitty-themes
    settings = {
      background_opacity = "0.8";
      confirm_os_window_close = 0;
      enable_audio_bell = false;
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
    platformTheme.name = "gtk";
  };

  programs.bash.enable = true;
}

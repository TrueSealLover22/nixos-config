{
  config,
  ...
}:

{
  programs.kitty = {
    enable = true;
    font = {
      name = "JetBrainsMono Nerd Font";
      size = 12;
    };
    extraConfig = "include matugen.conf";
    settings = {
      # --- general ---
      window_padding_width = 8;
      confirm_os_window_close = 0;
      enable_audio_bell = false;
      cursor_shape = "block";
      cursor_blink_interval = 0;
      scrollback_lines = 10000;
      tab_bar_style = "fade";
      tab_fade = "0.25 0.5 0.75 1";
      tab_bar_edge = "bottom";
      background_opacity = "0.8";
      active_tab_font_style = "bold-italic";
      inactive_tab_font_style = "normal";
      active_tab_foreground = "#000000";
      active_tab_background = "#eeeeee";
      inactive_tab_foreground = "#444444";
      inactive_tab_background = "#999999";
      tab_title_template = "{index}: {title[:20]}";
    };
    keybindings = {
      "ctrl+shift+enter" = "new_window_with_cwd";
    };
  };

}

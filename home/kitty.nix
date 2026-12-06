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
      tab_bar_style = "fade";
      scrollback_lines = 10000;
    };
    keybindings = {
      "ctrl+shift+enter" = "new_window_with_cwd";
    };
  };

}

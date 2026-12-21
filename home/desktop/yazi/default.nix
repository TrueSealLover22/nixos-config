{ ... }: {
  programs.yazi = {
    enable = true;
    enableZshIntegration = true;
    # Do NOT set programs.yazi.theme here, otherwise Home Manager
    # will symlink a read-only ~/.config/yazi/theme.toml and block Matugen.
  };
}

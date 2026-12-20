{ pkgs, ... }:

{
  imports = [
    ./niri/default.nix
    ./waybar/default.nix
    ./rofi/default.nix
    ./mako/default.nix
    ./screenshot.nix
    ./foot/default.nix
    ./zsh/default.nix
    ./wallpaper.nix
    ./matugen/default.nix
    ./gtk-qt-theme/default.nix
  ];

  # Shared by Waybar, Rofi and Mako
  fonts.fontconfig.enable = true;
  home.packages = [ pkgs.nerd-fonts.jetbrains-mono ];
}

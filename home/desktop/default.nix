{ pkgs, ... }:

{
  imports = [
    ./niri/niri.nix
    ./waybar/default.nix
    ./rofi/default.nix
    ./mako.nix
    ./screenshot.nix
    ./foot.nix
    ./zsh.nix
    ./wallpaper.nix
    ./matugen/default.nix
    ./gtk-qt.nix
  ];

  # Shared by Waybar, Rofi and Mako
  fonts.fontconfig.enable = true;
  home.packages = [ pkgs.nerd-fonts.jetbrains-mono ];
}

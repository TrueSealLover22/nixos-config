{ pkgs, ... }:

{
  imports = [
    ./niri.nix
    ./waybar.nix
    ./rofi.nix
    ./mako.nix
    ./screenshot.nix
    ./media.nix
    ./foot.nix
    ./zsh.nix
    ./wallpaper.nix
  ];

  # Shared by Waybar, Rofi and Mako
  fonts.fontconfig.enable = true;
  home.packages = [ pkgs.nerd-fonts.jetbrains-mono ];
}

{ pkgs, ... }:

{
  home.packages = with pkgs; [
    # foot is installed by foot.nix
    xwayland-satellite # X11 apps and most games
  ];

  xdg.configFile."niri/config.kdl".source = ./config.kdl;
}

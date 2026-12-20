{ pkgs, ... }:

{
  home.packages = with pkgs; [
    rofi
    papirus-icon-theme
  ];

  xdg.configFile = {
    "rofi/config.rasi".source = ./config.rasi;
    "rofi/minimal.rasi".source = ./minimal.rasi;
  };
}

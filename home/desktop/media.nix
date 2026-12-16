{ pkgs, ... }:

# Tools used by the audio and brightness keys in config.kdl
{
  home.packages = with pkgs; [
    wireplumber # provides wpctl
    pavucontrol
    playerctl
    brightnessctl
  ];
}

{ ... }:

{
  programs.waybar = {
    enable = true;
    systemd.enable = true;

    settings.mainBar = builtins.fromJSON (builtins.readFile ./config.jsonc);

    style = ./style.css;
  };
}

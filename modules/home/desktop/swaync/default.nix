{ pkgs, ... }:

{
  services.swaync = {
    enable = true;
    settings = builtins.fromJSON (builtins.readFile ./config.json);
    style = ./style.css;
  };

  home.packages = with pkgs; [
    (writeShellScriptBin "swaync-btn" (builtins.readFile ./swaync-btn.sh))
    libnotify # notify-send
    pulseaudio # pactl only
  ];
}

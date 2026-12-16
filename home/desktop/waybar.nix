{ ... }:

{
  programs.waybar = {
    enable = true;
    systemd.enable = true; # don't also spawn it from niri
    settings.mainBar = {
      layer = "top";
      position = "top";
      height = 28;
      modules-left = [
        "niri/workspaces"
        "niri/window"
      ];
      modules-center = [ "clock" ];
      modules-right = [
        "pulseaudio"
        "backlight"
        "network"
        "battery"
        "tray"
      ];

      clock.format = "{:%a %d %b  %H:%M}";
      pulseaudio = {
        format = "VOL {volume}%";
        format-muted = "MUTED";
        on-click = "pavucontrol";
      };
      backlight.format = "BRI {percent}%";
      network = {
        format-wifi = "WIFI {signalStrength}%";
        format-ethernet = "ETH";
        format-disconnected = "OFFLINE";
      };
      battery = {
        format = "BAT {capacity}%";
        states = {
          warning = 30;
          critical = 15;
        };
      };
    };
    style = ''
      * {
        font-family: "JetBrainsMono Nerd Font";
        font-size: 12px;
        border: none;
        border-radius: 0;
        min-height: 0;
      }
      window#waybar {
        background: #000000;
        color: #ffffff;
        border-bottom: 1px solid #333333;
      }
      #workspaces button { padding: 0 8px; color: #777777; }
      #workspaces button.active { color: #000000; background: #ffffff; }
      #window, #clock, #pulseaudio, #backlight, #network, #battery, #tray {
        padding: 0 8px;
      }
      #battery.critical { color: #ff5555; }
    '';
  };
}

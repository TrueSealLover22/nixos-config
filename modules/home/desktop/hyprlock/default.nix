# modules/home/desktop/hyprlock/default.nix
{ config, lib, ... }:

{
  systemd.user.services.hyprlock = {
    Unit.Description = "Hyprlock screen locker";
    Service.ExecStart = lib.getExe config.programs.hyprlock.package;
  };
  programs.hyprlock = {
    enable = true;
    settings = {
      source = [ "~/.config/hypr/hyprlock-colors.conf" ];
      general = {
        no_fade_in = true;
        no_fade_out = true;
        disable_loading_bar = false;
        hide_cursor = true;
        immediate_render = true;
      };

      background = [
        {
          monitor = "";
          color = "$bg";
          blur_passes = 1;
          contrast = 0.8916;
          brightness = 0.8172;
          vibrancy = 0.8916;
          vibrancy_darkness = 0.0;
        }
      ];

      shape = [
        # Authenticate box
        {
          monitor = "";
          size = "500, 100";
          color = "rgba(0, 0, 0, 0)";
          rounding = 0;
          border_size = 2;
          border_color = "$border";
          rotate = 0;
          position = "0, 0";
          halign = "center";
          valign = "center";
        }
        # Black patch that "cuts" the top border behind the title
        {
          monitor = "";
          size = "200, 20";
          color = "$bg";
          rounding = 0;
          border_size = 2;
          border_color = "$bg";
          rotate = 0;
          position = "-130, 50";
          halign = "center";
          valign = "center";
          zindex = 5;
        }
      ];

      label = [
        # Date and time
        {
          monitor = "";
          text = ''cmd[update:1000] echo -e "$(date +"%A, %B %d - %I:%M")"'';
          color = "$fg";
          font_family = "GohuFont 14 Nerd Font:pixelsize=14";
          font_size = 15;
          position = "0, 500";
          halign = "center";
          valign = "center";
        }
        # Title
        {
          monitor = "";
          text = "Authenticate into nixos";
          color = "$fg_dim";
          font_family = "GohuFont 14 Nerd Font:pixelsize=14";
          font_size = 11;
          position = "-130, 50";
          halign = "center";
          valign = "center";
          zindex = 5;
        }
        # Username
        {
          monitor = "";
          text = "<b>  Username: $USER </b>";
          color = "$fg_dim";
          font_family = "GohuFont 14 Nerd Font:pixelsize=14";
          font_size = 11;
          position = "-150, 15";
          halign = "center";
          valign = "center";
          zindex = 1;
        }
        # Password label
        {
          monitor = "";
          text = "<b> Password: </b>";
          color = "$fg_dim";
          font_family = "GohuFont 14 Nerd Font:pixelsize=14";
          font_size = 11;
          position = "-185, -15";
          halign = "center";
          valign = "center";
          zindex = 5;
        }
        # Notification (empty)
        {
          monitor = "";
          text = "";
          color = "$fg_dim";
          font_family = "GohuFont 14 Nerd Font:pixelsize=14";
          font_size = 14;
          position = "0, 400";
          halign = "center";
          valign = "center";
          zindex = 10;
        }
      ];

      input-field = [
        {
          monitor = "";
          size = "200, 50";
          outline_thickness = -1;
          dots_size = 0.2;
          dots_spacing = 0.2;
          dots_center = false;
          outer_color = "rgba(0, 0, 0, 0)";
          inner_color = "rgba(0, 0, 0, 0)";
          font_color = "$fg_dim";
          check_color = "$accent";
          fail_color = "$error";
          fade_on_empty = false;
          placeholder_text = "";
          hide_input = false;
          position = "800, -15";
          halign = "left";
          valign = "center";
        }
      ];
    };
  };
}

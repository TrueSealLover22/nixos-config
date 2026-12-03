{
  pkgs,
  ...
}:

{
  programs.hyprland = {
    enable = true;
    xwayland.enable = true;
    withUWSM = true; # recommended session manager; select "Hyprland (uwsm)" at login
  };

  environment.systemPackages = with pkgs; [
    waybar # bar (skip if using a shell like Noctalia)
    wofi # launcher
    mako # notifications
    hyprpaper # wallpaper
    hyprlock
    hypridle
    hyprlauncher
  ];
}

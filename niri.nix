# /etc/nixos/nixos-config/niri.nix
{ pkgs, ... }:
{
  programs.niri.enable = true;

  # Login manager: tiny TUI greeter that launches niri
  #services.greetd = {
  #  enable = true;
  #  settings.default_session = {
  #    command = "${pkgs.greetd.tuigreet}/bin/tuigreet --time --remember --cmd niri-session";
  #   user = "greeter";
  # };
  #};

  # Portals, audio, polkit
  /*
    xdg.portal = {
      enable = true;
      extraPortals = [
        pkgs.xdg-desktop-portal-gnome
        pkgs.xdg-desktop-portal-gtk
        pkgs.kdePackages.xdg-desktop-portal-kde
      ];
      config.niri = {
        default = [
          "gnome"
          "gtk"
        ];
        "org.freedesktop.impl.portal.ScreenCast" = [ "gnome" ];
        "org.freedesktop.impl.portal.Screenshot" = [ "gnome" ];
        "org.freedesktop.impl.portal.FileChooser" = [ "kde" ];
      };
    };
  */

  qt = {
    enable = true;
    platformTheme = "qt5ct"; # or "qt5ct"/"gnome" if you prefer
  };

  environment.sessionVariables.NIXOS_OZONE_WL = "1";

  environment.systemPackages = with pkgs; [
    fuzzel # launcher
    waybar # bar
    mako # notifications
    swaybg # wallpaper
    swaylock # lock screen
    brightnessctl
    xwayland-satellite # X11 apps (Steam, Sober, etc.)
  ];

  fonts.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
    noto-fonts
    noto-fonts-color-emoji
  ];

  # NVIDIA-only laptop: stops niri from leaking VRAM on Wayland
  environment.etc."nvidia/nvidia-application-profiles-rc.d/50-limit-free-buffer-pool-in-wayland-compositors.json".text =
    builtins.toJSON {
      rules = [
        {
          pattern = {
            feature = "procname";
            matches = "niri";
          };
          profile = "Limit Free Buffer Pool On Wayland Compositors";
        }
      ];
      profiles = [
        {
          name = "Limit Free Buffer Pool On Wayland Compositors";
          settings = [
            {
              key = "GLVidHeapReuseRatio";
              value = 0;
            }
          ];
        }
      ];
    };
}

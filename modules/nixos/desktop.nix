{ pkgs, ... }:

let
  inherit (pkgs) swayosd;
in
{
  # ───────────── Session: greetd + tuigreet -> niri ─────────────
  programs.niri.enable = true;

  services = {
    greetd = {
      enable = true;
      settings.default_session = {
        command = "${pkgs.tuigreet}/bin/tuigreet --time --remember --remember-session --cmd niri-session";
        user = "greeter";
      };
    };
    udev.packages = [ swayosd ];
    dbus.packages = [ swayosd ];
    gnome.gnome-keyring.enable = true;
  };

  # keep greetd's output off the login screen
  systemd = {
    services = {
      greetd.serviceConfig = {
        Type = "idle";
        StandardInput = "tty";
        StandardOutput = "tty";
        StandardError = "journal";
        TTYReset = true;
        TTYVHangup = true;
        TTYVTDisallocate = true;
      };
      swayosd-libinput-backend = {
        description = "SwayOSD LibInput backend for CAPSLOCK, NUMLOCK, SCROLLLOCK";
        documentation = [ "https://github.com/ErikReider/SwayOSD" ];
        wantedBy = [ "graphical.target" ];
        partOf = [ "graphical.target" ];
        after = [ "graphical.target" ];
        serviceConfig = {
          Type = "dbus";
          BusName = "org.erikreider.swayosd";
          ExecStart = "${swayosd}/bin/swayosd-libinput-backend";
          Restart = "on-failure";
        };
      };
    };
    # tuigreet --remember needs a writable cache dir
    tmpfiles.rules = [ "d /var/cache/tuigreet 0755 greeter greeter - -" ];
  };

  security = {
    polkit.enable = true;
    pam.services = {
      greetd.enableGnomeKeyring = true;
      hyprlock = { };
    };
  };

  xdg.portal.enable = true;

  environment.sessionVariables = {
    NIXOS_OZONE_WL = "1"; # Electron/Chromium use native Wayland
    LIBVA_DRIVER_NAME = "nvidia"; # VA-API via nvidia-vaapi-driver
    __GLX_VENDOR_LIBRARY_NAME = "nvidia";
    NVD_BACKEND = "direct";
    _JAVA_AWT_WM_NONREPARENTING = "1";
  };
}

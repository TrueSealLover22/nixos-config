{
  pkgs,
  ...
}:

{
  home.stateVersion = "26.05"; # same as system.stateVersion; don't change later

  imports = [
    ./nvim/neovim.nix
    ./fastfetch.nix
    ./desktop
  ];

  programs.git = {
    enable = true;
    settings = {
      user.name = "limerence";
      user.email = "andiahmadfahryza@gmail.com";
    };
  };

  services.swayosd.enable = true;

  # ───────────── Window manager ─────────────
  # Edit home/niri/config.kdl in the repo; niri live-reloads it after a rebuild.
  # Check syntax with: niri validate
  # xdg.configFile."niri/config.kdl".source = ./niri/config.kdl;

  # niri has no built-in notifications or polkit agent
  services.mako.enable = true;
  systemd.user.services.polkit-gnome-agent = {
    Unit = {
      Description = "polkit-gnome authentication agent";
      After = [ "graphical-session.target" ];
      PartOf = [ "graphical-session.target" ];
    };
    Service = {
      ExecStart = "${pkgs.polkit_gnome}/libexec/polkit-gnome-authentication-agent-1";
      Restart = "on-failure";
    };
    Install.WantedBy = [ "graphical-session.target" ];
  };

  # ───────────── Look and feel ─────────────
  home.pointerCursor = {
    enable = true;
    name = "Bibata-Modern-Classic";
    package = pkgs.bibata-cursors;
    size = 24;
    gtk.enable = true;
    x11.enable = true;
  };
}

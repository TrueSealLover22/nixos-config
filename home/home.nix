{
  config,
  pkgs,
  inputs,
  ...
}:

{
  home.stateVersion = "26.05"; # use the same value as system.stateVersion; don't change it later

  imports = [
    ./neovim.nix
    ./hyprland.nix
    ./fastfetch.nix
    ./kitty.nix
  ];

  programs.git = {
    enable = true;
    config.safe.directory = "/etc/nixos/nixos-config";
    settings = {
      user.name = "dimorgan";
      user.email = "andiahmadfahryza@gmail.com";
    };
  };

  home.pointerCursor = {
    enable = true;
    name = "Bibata-Modern-Classic";
    package = pkgs.bibata-cursors;
    size = 24;
    gtk.enable = true;
    x11.enable = true;
    hyprcursor.enable = true; # sets HYPRCURSOR_THEME/SIZE for Hyprland
  };

  gtk = {
    enable = true;
    font = {
      name = "Inter";
      size = 11;
      package = pkgs.inter;
    };
    iconTheme = {
      name = "Tela";
      package = pkgs.tela-icon-theme;
    };
  };

  dconf.settings."org/gnome/desktop/interface" = {
    font-name = "Inter 11";
    icon-theme = "Tela";
  };

  qt = {
    enable = true;
    platformTheme.name = "adwaita";
    style.name = "adwaita-dark";
  };

  systemd.user.services.matugen-watch = {
    Unit = {
      Description = "Apply user matugen templates when the wallpaper changes";
      PartOf = [ "graphical-session.target" ];
      After = [ "graphical-session.target" ];
    };
    Service = {
      ExecStart = "${
        pkgs.writeShellApplication {
          name = "matugen-watch";
          runtimeInputs = with pkgs; [
            inotify-tools
            matugen
            procps
            coreutils
            bash
            hyprland
          ];
          text = builtins.readFile ./matugen-watch.sh;
        }
      }/bin/matugen-watch";
      Restart = "on-failure";
    };
    Install.WantedBy = [ "graphical-session.target" ];
  };

  programs.bash.enable = true;
}

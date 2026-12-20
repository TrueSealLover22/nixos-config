{ config, pkgs, ... }:

{
  gtk = {
    enable = true;
    font = {
      name = "GohuFont 11 Nerd Font";
      size = 11;
    };
    iconTheme = {
      name = "Papirus-Dark";
    };
    theme = {
      name = "adw-gtk3-dark";
      package = pkgs.adw-gtk3;
    };
    gtk3.extraConfig.gtk-application-prefer-dark-theme = true;
    gtk4.extraConfig.gtk-application-prefer-dark-theme = true;
    gtk4.theme = null; # stops HM from symlinking gtk-4.0/gtk.css, so matugen can write it
  };

  dconf.settings."org/gnome/desktop/interface" = {
    font-name = "GohuFont 11 Nerd Font 11";
    monospace-font-name = "GohuFont 11 Nerd Font Mono 11";
    icon-theme = "Papirus-Dark";
    color-scheme = "prefer-dark";
    gtk-theme = "adw-gtk3-dark";
  };

  qt = {
    enable = true;
    platformTheme.name = "qtct";
    # no qt.style.name here
    qt6ctSettings.Appearance = {
      style = "Fusion";
      custom_palette = true;
      color_scheme_path = "${config.home.homeDirectory}/.config/qt6ct/colors/matugen.conf";
    };
    qt5ctSettings.Appearance = {
      style = "Fusion";
      custom_palette = true;
      color_scheme_path = "${config.home.homeDirectory}/.config/qt5ct/colors/matugen.conf";
    };
  };
  home.packages = with pkgs; [
    libsForQt5.qt5ct
    qt6Packages.qt6ct
  ];
}

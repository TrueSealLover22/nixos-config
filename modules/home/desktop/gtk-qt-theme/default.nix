{ config, pkgs, ... }:

let
  uiFont = "GohuFont 11 Nerd Font";
  monoFont = "GohuFont 11 Nerd Font Mono";
  iconTheme = "Papirus-Dark";
  gtkTheme = "adw-gtk3-dark";
  qtctAppearance = qtct: {
    style = "Fusion";
    custom_palette = true;
    color_scheme_path = "${config.home.homeDirectory}/.config/${qtct}/colors/matugen.conf";
  };
in
{
  gtk = {
    enable = true;
    font = {
      name = uiFont;
      size = 11;
    };
    iconTheme = {
      name = iconTheme;
    };
    theme = {
      name = gtkTheme;
      package = pkgs.adw-gtk3;
    };
    gtk3.extraConfig.gtk-application-prefer-dark-theme = true;
    gtk4.extraConfig.gtk-application-prefer-dark-theme = true;
    gtk4.theme = null; # stops HM from symlinking gtk-4.0/gtk.css, so matugen can write it
  };

  dconf.settings."org/gnome/desktop/interface" = {
    font-name = "${uiFont} 11";
    monospace-font-name = "${monoFont} 11";
    icon-theme = iconTheme;
    color-scheme = "prefer-dark";
    gtk-theme = gtkTheme;
  };

  qt = {
    enable = true;
    platformTheme.name = "qtct";
    # no qt.style.name here
    qt6ctSettings.Appearance = qtctAppearance "qt6ct";
    qt5ctSettings.Appearance = qtctAppearance "qt5ct";
  };
}

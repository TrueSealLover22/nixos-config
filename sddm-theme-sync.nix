{ pkgs, ... }:
let
  template = pkgs.writeText "sddm-colors.qml" ''
    import QtQuick 2.15
    Item {
        readonly property color text:      "{{colors.on_surface.dark.hex}}"
        readonly property color textDim:   "{{colors.on_surface_variant.dark.hex}}"
        readonly property color muted:     "{{colors.outline.dark.hex}}"
        readonly property color raised:    "{{colors.surface_container_highest.dark.hex}}"
        readonly property color surface:   "{{colors.surface_container_high.dark.hex}}"
        readonly property color container: "{{colors.surface_container.dark.hex}}"
        readonly property color card:      "{{colors.surface_container_low.dark.hex}}"
        readonly property color base:      "{{colors.surface.dark.hex}}"
        readonly property color accent:      "{{colors.primary.dark.hex}}"
        readonly property color textOnAccent: "{{colors.on_primary.dark.hex}}"
    }
  '';

  matugenConf = pkgs.writeText "sddm-matugen.toml" ''
    [config]

    [templates.sddm]
    input_path = "${template}"
    output_path = "/var/lib/sddm-theme/Colors.qml"
  '';

  wall = "/home/dimorgan/.cache/serpantinum/wallpaper/current_wallpaper.png";

  sync = pkgs.writeShellScript "sddm-theme-sync" ''
    set -e
    [ -f "${wall}" ] || exit 0
    install -m 0644 "${wall}" /var/lib/sddm-theme/wallpaper
    ${pkgs.matugen}/bin/matugen image "${wall}" -c ${matugenConf} -m dark --prefer saturation
    chmod 0644 /var/lib/sddm-theme/Colors.qml
  '';
in
{
  systemd.tmpfiles.rules = [ "d /var/lib/sddm-theme 0755 root root -" ];

  systemd.paths.sddm-theme-sync = {
    wantedBy = [ "multi-user.target" ];
    pathConfig.PathChanged = wall;
  };

  systemd.services.sddm-theme-sync = {
    wantedBy = [ "multi-user.target" ]; # run once at boot too
    unitConfig.ConditionPathExists = wall;
    serviceConfig = {
      Type = "oneshot";
      ExecStart = sync;
    };
  };
}

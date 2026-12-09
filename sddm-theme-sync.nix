{ pkgs, ... }:
let
  template = pkgs.writeText "sddm-colors.qml" ''
    import QtQuick
    Item {
        readonly property color darkText:         "{{colors.on_surface.dark.hex}}"
        readonly property color darkPrimary:      "{{colors.primary.dark.hex}}"
        readonly property color darkSecondary:    "{{colors.secondary.dark.hex}}"
        readonly property color darkSurface:      "{{colors.surface_container.dark.hex}}"
        readonly property color darkSurfaceSolid: "{{colors.surface_container_high.dark.hex}}"
        readonly property color darkHover:        "{{colors.surface_container_highest.dark.hex}}"
        readonly property color darkFieldBox:     "{{colors.outline_variant.dark.hex}}"
        readonly property color darkOnPrimary:    "{{colors.on_primary.dark.hex}}"
        readonly property color darkError:        "{{colors.error.dark.hex}}"

        readonly property color lightText:         "{{colors.on_surface.light.hex}}"
        readonly property color lightPrimary:      "{{colors.primary.light.hex}}"
        readonly property color lightSecondary:    "{{colors.secondary.light.hex}}"
        readonly property color lightSurface:      "{{colors.surface_container.light.hex}}"
        readonly property color lightSurfaceSolid: "{{colors.surface_container_high.light.hex}}"
        readonly property color lightHover:        "{{colors.surface_container_highest.light.hex}}"
        readonly property color lightFieldBox:     "{{colors.outline_variant.light.hex}}"
        readonly property color lightOnPrimary:    "{{colors.on_primary.light.hex}}"
        readonly property color lightError:        "{{colors.error.light.hex}}"
    }
  '';
  matugenConf = pkgs.writeText "sddm-matugen.toml" ''
    [config]

    [templates.sddm]
    input_path = "${template}"
    output_path = "/var/lib/sddm-theme/Colors.qml"
  '';

  wall = "/home/limerence/.cache/serpantinum/wallpaper/current_wallpaper.png";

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

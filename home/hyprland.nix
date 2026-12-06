{ lib, ... }:
let
  hyprSrc = ./hypr; # the hypr/ folder in your config repo, next to this module
  rel = p: lib.removePrefix "${toString hyprSrc}/" (toString p);

  luaFiles = lib.filter (p: lib.hasSuffix ".lua" (toString p) && rel p != "matugen-colors.lua") (
    lib.filesystem.listFilesRecursive hyprSrc
  );
in
{
 wayland.windowManager.hyprland = {
    enable = true;
    package = null;
    portalPackage = null;
    systemd.enable = false; # needed with UWSM
    # settings = { ... };     # see below
  }; 

  xdg.configFile = lib.listToAttrs (
    map (p: {
      name = "hypr/${rel p}";
      value.source = p;
    }) luaFiles
  );
}

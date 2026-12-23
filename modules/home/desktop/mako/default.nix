{ config, lib, ... }:

{
  services.mako = {
    enable = true;
    settings = {
      # colors come from matugen
      include = "${config.xdg.configHome}/mako/colors";

      font = "GohuFont 14 Nerd Font:pixelsize=14";
      border-size = 1;
      border-radius = 0;
      default-timeout = 5000;
    };
  };

  # fallback so mako can start before matugen has ever run
  home.activation.makoColorsFallback = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
    f="${config.xdg.configHome}/mako/colors"
    if [ ! -e "$f" ]; then
      mkdir -p "$(dirname "$f")"
      printf 'background-color=#000000\ntext-color=#ffffff\nborder-color=#ffffff\nprogress-color=#ffffff\n' > "$f"
    fi
  '';
}

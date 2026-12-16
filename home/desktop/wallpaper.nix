{ pkgs, ... }:

let
  # wallpaper [seconds] [folder]
  wallpaper = pkgs.writeShellScriptBin "wallpaper" ''
    set -u
    interval="''${1:-300}"
    dir="''${2:-$HOME/Pictures/Wallpapers}"
    current=""
    pid=""

    trap '[ -n "$pid" ] && kill "$pid" 2>/dev/null' EXIT
    trap 'exit 0' INT TERM

    while true; do
      # random image, skipping the one on screen
      next="$(find -L "$dir" -type f \
        \( -iname '*.jpg' -o -iname '*.jpeg' -o -iname '*.png' \) \
        | grep -vxF "$current" | shuf -n 1)"

      if [ -n "$next" ]; then
        ${pkgs.swaybg}/bin/swaybg -m fill -i "$next" &
        new=$!
        sleep 1 # let the new one draw before removing the old one
        [ -n "$pid" ] && kill "$pid" 2>/dev/null
        pid=$new
        current="$next"
      elif [ -z "$current" ]; then
        echo "No images found in $dir" >&2
      fi

      sleep "$interval"
    done
  '';
in
{
  home.packages = [ wallpaper ];

  systemd.user.services.wallpaper = {
    Unit = {
      Description = "Rotate wallpapers with swaybg";
      PartOf = [ "graphical-session.target" ];
      After = [ "graphical-session.target" ];
    };
    Service = {
      ExecStart = "${wallpaper}/bin/wallpaper 300"; # seconds
      Restart = "on-failure";
    };
    Install.WantedBy = [ "graphical-session.target" ];
  };
}

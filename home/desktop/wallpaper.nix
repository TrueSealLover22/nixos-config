{ pkgs, inputs, ... }:

let
  awww = inputs.awww.packages.${pkgs.stdenv.hostPlatform.system}.default;
  wallpaper = pkgs.writeShellApplication {
    name = "wallpaper";
    runtimeInputs = [
      awww
      pkgs.matugen
      pkgs.systemd
      pkgs.coreutils
    ];
    text = ''
      default="$HOME/Pictures/Wallpapers/ddg_10_0007.jpg"
      dir="$HOME/Pictures/Wallpapers"
      state="''${XDG_STATE_HOME:-$HOME/.local/state}/wallpaper-current"

      if [ $# -ge 1 ]; then
        if [ -f "$1" ]; then
          img="$(realpath "$1")"
        elif [ -f "$dir/$1" ]; then
          img="$dir/$1"
        else
          echo "wallpaper: '$1' not found" >&2
          exit 1
        fi
      elif [ -f "$state" ] && [ -f "$(cat "$state")" ]; then
        img="$(cat "$state")"
      else
        img="$default"
      fi

      mkdir -p "$(dirname "$state")"
      printf '%s' "$img" > "$state"
            for svc in awww-daemon awww-daemon-overview; do
              systemctl --user is-active --quiet "$svc.service" \
                || systemctl --user start "$svc.service"
            done

            # wait until both daemons answer AND have outputs (max ~10s)
            ready=0
            for _ in $(seq 1 20); do
              if [ -n "$(awww query 2>/dev/null)" ] \
                && [ -n "$(awww query -n overview 2>/dev/null)" ]; then
                ready=1
                break
              fi
              sleep 0.5
            done

            if [ "$ready" -ne 1 ]; then
              echo "wallpaper: awww daemons not ready" >&2
              exit 1
            fi
            awww img "$img" \
              --resize crop \
              --transition-type fade \
              --transition-duration 1

            awww img -n overview "$img" \
              --resize crop \
              --transition-type none

            matugen image "$img" --mode dark --source-color-index 0
    '';
  };
in
{
  home.packages = [
    wallpaper
    awww
  ];

  systemd.user.services.awww-daemon = {
    Unit = {
      Description = "awww wallpaper daemon";
      PartOf = [ "graphical-session.target" ];
      After = [ "graphical-session.target" ];
      StartLimitIntervalSec = 0; # added
    };
    Service = {
      ExecStart = "${awww}/bin/awww-daemon";
      Restart = "on-failure";
      RestartSec = 1; # added
    };
    Install.WantedBy = [ "graphical-session.target" ];
  };

  systemd.user.services.wallpaper-init = {
    Unit = {
      Description = "Set initial wallpaper";
      PartOf = [ "graphical-session.target" ];
      After = [
        "graphical-session.target"
        "awww-daemon.service"
        "awww-daemon-overview.service"
      ];
      Requires = [
        "awww-daemon.service"
        "awww-daemon-overview.service"
      ];
      StartLimitIntervalSec = 60;
      StartLimitBurst = 5;
    };
    Service = {
      Type = "oneshot";
      ExecStart = "${wallpaper}/bin/wallpaper";
      Restart = "on-failure";
      RestartSec = 2;
    };
    Install.WantedBy = [ "graphical-session.target" ];
  };

  systemd.user.services.awww-daemon-overview = {
    Unit = {
      Description = "awww wallpaper daemon (overview backdrop)";
      PartOf = [ "graphical-session.target" ];
      After = [ "graphical-session.target" ];
      StartLimitIntervalSec = 0; # added
    };
    Service = {
      ExecStart = "${awww}/bin/awww-daemon --namespace overview";
      Restart = "on-failure";
      RestartSec = 1; # added
    };
    Install.WantedBy = [ "graphical-session.target" ];
  };

}

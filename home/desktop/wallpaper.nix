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

      if [ $# -ge 1 ]; then
        if [ -f "$1" ]; then
          img="$1"
        elif [ -f "$dir/$1" ]; then
          img="$dir/$1"
        else
          echo "wallpaper: '$1' not found" >&2
          exit 1
        fi
      else
        img="$default"
      fi

      for svc in awww-daemon awww-daemon-overview; do
        systemctl --user is-active --quiet "$svc.service" \
          || systemctl --user start "$svc.service"
      done

      # wait until both daemons answer (max ~5s)
      for _ in $(seq 1 10); do
        awww query >/dev/null 2>&1 && awww query -n overview >/dev/null 2>&1 && break
        sleep 0.5
      done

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
    };
    Service = {
      ExecStart = "${awww}/bin/awww-daemon";
      Restart = "on-failure";
    };
    Install.WantedBy = [ "graphical-session.target" ];
  };

  # sets the default wallpaper at login, after the daemon is up
  systemd.user.services.wallpaper-init = {
    Unit = {
      Description = "Set initial wallpaper";
      PartOf = [ "graphical-session.target" ];
      Requires = [
        "awww-daemon.service"
        "awww-daemon-overview.service"
      ];
      After = [
        "awww-daemon.service"
        "awww-daemon-overview.service"
      ];
    };
    Service = {
      Type = "oneshot";
      ExecStart = "${wallpaper}/bin/wallpaper";
    };
    Install.WantedBy = [ "graphical-session.target" ];
  };

  systemd.user.services.awww-daemon-overview = {
    Unit = {
      Description = "awww wallpaper daemon (overview backdrop)";
      PartOf = [ "graphical-session.target" ];
      After = [ "graphical-session.target" ];
    };
    Service = {
      ExecStart = "${awww}/bin/awww-daemon --namespace overview";
      Restart = "on-failure";
    };
    Install.WantedBy = [ "graphical-session.target" ];
  };
}

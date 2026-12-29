{
  config,
  lib,
  pkgs,
  ...
}:
let
  lock = "${pkgs.systemd}/bin/systemctl --user start hyprlock.service";
in
{
  systemd.user.services.hyprlock = {
    Unit.Description = "Hyprlock screen locker";
    Service.ExecStart = lib.getExe config.programs.hyprlock.package;
  };

  services.swayidle = {
    enable = true;
    events = {
      before-sleep = "${lock} && ${pkgs.coreutils}/bin/sleep 1";
      lock = lock;
    };
    timeouts = [
      {
        timeout = 300;
        command = lock;
      }
      {
        timeout = 600;
        command = "${pkgs.niri}/bin/niri msg action power-off-monitors";
        resumeCommand = "${pkgs.niri}/bin/niri msg action power-on-monitors";
      }
    ];
  };
}

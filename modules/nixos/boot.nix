{ pkgs, ... }:

{
  # ───────────── Boot ─────────────
  boot = {
    loader = {
      systemd-boot = {
        enable = true;
        configurationLimit = 10;
      };
      efi.canTouchEfiVariables = true;
      timeout = 0; # hides the boot menu; hold a key at boot to show it
    };
    kernelPackages = pkgs.linuxPackages_zen;
    consoleLogLevel = 3;
    kernelParams = [
      "quiet"
      "udev.log_priority=3"
    ];
  };
}

_:

{
  # ───────────── Networking / locale ─────────────
  networking.hostName = "LOQ15Nix";
  networking.networkmanager = {
    enable = true;
    insertNameservers = [
      "1.1.1.1"
      "9.9.9.9"
    ];
  };
  time.timeZone = "Asia/Jakarta";
  i18n.defaultLocale = "en_US.UTF-8";
}

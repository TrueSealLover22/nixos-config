{ pkgs, ... }:

{
  # ───────────── Audio / printing / misc services ─────────────
  services = {
    pulseaudio.enable = false;
    pipewire = {
      enable = true;
      alsa.enable = true;
      alsa.support32Bit = true;
      pulse.enable = true;
    };
    printing.enable = true;
    flatpak.enable = true;
    upower.enable = true;
    fwupd.enable = true;
    power-profiles-daemon.enable = true;
    blueman.enable = true;
    fstrim.enable = true;
  };
  security.rtkit.enable = true;
  systemd.services.flatpak-repo = {
    wantedBy = [ "multi-user.target" ];
    path = [ pkgs.flatpak ];
    script = ''
      flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo
    '';
  };
  hardware.bluetooth.enable = true;

  # ───────────── Laptop ─────────────
  zramSwap = {
    enable = true;
    memoryPercent = 50;
  };
  # suspend hangs on wake on this machine
  systemd.targets = {
    sleep.enable = false;
    suspend.enable = false;
    hibernate.enable = false;
    hybrid-sleep.enable = false;
  };
}

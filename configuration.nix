{
  config,
  pkgs,
  inputs,
  freesmlauncher,
  ...
}:

{
  imports = [ ./hardware-configuration.nix ];

  # ───────────── Nix ─────────────
  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];
  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 14d";
  };
  nix.optimise.automatic = true;
  nixpkgs.config.allowUnfree = true;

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

  # ───────────── NVIDIA ─────────────
  services.xserver.videoDrivers = [ "nvidia" ];
  hardware.graphics = {
    enable = true;
    enable32Bit = true;
  };
  hardware.nvidia = {
    modesetting.enable = true;
    open = true;
    nvidiaSettings = true;
    powerManagement.enable = true;
    package = config.boot.kernelPackages.nvidiaPackages.latest;
  };
  hardware.nvidia-container-toolkit.enable = true;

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

  # ───────────── Session: greetd + tuigreet -> niri ─────────────
  programs.niri.enable = true;

  services.greetd = {
    enable = true;
    settings.default_session = {
      command = "${pkgs.tuigreet}/bin/tuigreet --time --remember --remember-session --cmd niri-session";
      user = "greeter";
    };
  };
  # keep greetd's output off the login screen
  systemd.services.greetd.serviceConfig = {
    Type = "idle";
    StandardInput = "tty";
    StandardOutput = "tty";
    StandardError = "journal";
    TTYReset = true;
    TTYVHangup = true;
    TTYVTDisallocate = true;
  };
  # tuigreet --remember needs a writable cache dir
  systemd.tmpfiles.rules = [ "d /var/cache/tuigreet 0755 greeter greeter - -" ];

  security.polkit.enable = true;
  services.gnome.gnome-keyring.enable = true;
  security.pam.services.greetd.enableGnomeKeyring = true;

  xdg.portal = {
    enable = true;
    extraPortals = [ pkgs.xdg-desktop-portal-gtk ];
  };

  environment.sessionVariables = {
    NIXOS_OZONE_WL = "1"; # Electron/Chromium use native Wayland
    LIBVA_DRIVER_NAME = "nvidia"; # VA-API via nvidia-vaapi-driver
    __GLX_VENDOR_LIBRARY_NAME = "nvidia";
    NVD_BACKEND = "direct";
    _JAVA_AWT_WM_NONREPARENTING = "1";
  };

  # ───────────── Audio / printing / misc services ─────────────
  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };
  services.printing.enable = true;
  services.flatpak.enable = true;
  systemd.services.flatpak-repo = {
    wantedBy = [ "multi-user.target" ];
    path = [ pkgs.flatpak ];
    script = ''
      flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo
    '';
  };
  hardware.bluetooth.enable = true;

  services.udev.packages = [ pkgs.swayosd ];
  services.dbus.packages = [ pkgs.swayosd ];

  systemd.services.swayosd-libinput-backend = {
    description = "SwayOSD LibInput backend for CAPSLOCK, NUMLOCK, SCROLLLOCK";
    documentation = [ "https://github.com/ErikReider/SwayOSD" ];
    wantedBy = [ "graphical.target" ];
    partOf = [ "graphical.target" ];
    after = [ "graphical.target" ];
    serviceConfig = {
      Type = "dbus";
      BusName = "org.erikreider.swayosd";
      ExecStart = "${pkgs.swayosd}/bin/swayosd-libinput-backend";
      Restart = "on-failure";
    };
  };

  # ───────────── Laptop ─────────────
  services = {
    upower.enable = true;
    fwupd.enable = true;
    power-profiles-daemon.enable = true;
    blueman.enable = true;
    thermald.enable = false;
    fstrim.enable = true;
  };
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

  # ───────────── User / shell ─────────────
  users.users.limerence = {
    isNormalUser = true;
    description = "limerence";
    shell = pkgs.zsh;
    extraGroups = [
      "networkmanager"
      "wheel"
      "video"
    ];
  };

  security.pam.services.hyprlock = { };

  programs.appimage = {
    enable = true;
    binfmt = true;
  };

  programs = {
    dconf.enable = true; # needed by home-manager dconf.settings without a DE
    zsh.enable = true;
    zoxide.enable = true;
    starship.enable = true;
    direnv.enable = true;
    localsend.enable = true;
    git = {
      enable = true;
      config.safe.directory = "/etc/nixos/nixos-config";
    };
    steam.enable = true;
    gamemode.enable = true;
  };

  fonts.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
    inter
    noto-fonts
    noto-fonts-color-emoji
    gohufont
  ];

  fonts.fontconfig = {
    allowBitmaps = true; # default, but gohufont is a bitmap font
    defaultFonts = {
      monospace = [ "GohuFont" ];
      sansSerif = [ "GohuFont" ];
      serif = [ "GohuFont" ];
    };
  };

  # ───────────── Packages ─────────────
  environment.systemPackages = with pkgs; [
    # terminal tools
    vim
    wget
    git
    curl
    htop
    btop
    ripgrep
    yazi
    fd
    eza
    bat
    fzf
    jq
    tldr
    lazygit
    zip
    unzip
    nvtop
    pciutils
    tesseract

    # development
    python3
    uv
    nodejs
    gcc
    gnumake
    netbeans
    jdk25
    opencode
    qt6.qtdeclarative

    # desktop (niri session)
    foot
    rofi
    inputs.awww.packages.${pkgs.stdenv.hostPlatform.system}.awww
    wl-clipboard
    xwayland-satellite # X11 apps (Steam, etc.) under niri
    wlr-randr
    brightnessctl
    matugen
    copyq
    pavucontrol
    playerctl
    wireplumber

    # Icon
    papirus-icon-theme

    # gaming
    mangohud
    lutris
    heroic

    # apps
    firefox
    bitwarden-desktop
    qalculate-qt
    vesktop
    spotify
    zoom-us
    qdirstat
    qbittorrent
    nvidia-vaapi-driver
    obs-studio
    gimp
    freesmlauncher.packages.${pkgs.system}.freesmlauncher
  ];

  # Do NOT change after the initial install.
  system.stateVersion = "26.05";
}

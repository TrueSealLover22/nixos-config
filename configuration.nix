# Edit this configuration file to define what should be installed on
# your system. Help is available in the configuration.nix(5) man page, on
# https://search.nixos.org/options and in the NixOS manual (`nixos-help`).

{
  config,
  pkgs,
  inputs,
  serpantinum,
  ...
}:

{

  # nvidia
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
  # boot.kernelParams = [
  #  "nvidia.NVreg_PreserveVideoMemoryAllocations=1"
  #  "nvidia.NVreg_TemporaryFilePath=/var/tmp"
  #];

  hardware.cpu.amd.ryzen-smu.enable = true;

  systemd.services.ryzenadj-tune = {
    description = "Apply Ryzen CPU power limits";
    wantedBy = [ "multi-user.target" ];
    after = [ "systemd-modules-load.service" ];

    serviceConfig.Type = "oneshot";
    script = ''
      ${pkgs.ryzenadj}/bin/ryzenadj \
        --stapm-limit=45000 \
        --fast-limit=60000 \
        --slow-limit=45000
    '';
  };

  # steam
  programs.steam = {
    enable = true;
  };
  programs.gamemode.enable = true;

  imports = [
    # Include the results of the hardware scan.
    ./hardware-configuration.nix
    ./neovim.nix
    ./hyprland.nix
    ./sddm-theme-sync.nix
  ];

  #enable Nix Flakes and the new nix CLI
  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  systemd.targets = {
    sleep.enable = false;
    suspend.enable = false;
    hibernate.enable = false;
    hybrid-sleep.enable = false;
  };

  # Use the systemd-boot EFI boot loader.

  boot = {
    plymouth = {
      enable = true;
      theme = "rings";
      themePackages = with pkgs; [
        (adi1090x-plymouth-themes.override { selected_themes = [ "rings" ]; })
      ];
    };
    loader.systemd-boot.enable = true;
    loader.efi.canTouchEfiVariables = true;
    kernelPackages = pkgs.linuxPackages_zen;
    consoleLogLevel = 3;
    kernelParams = [
      "quiet"
      "splash"
      "udev.log_priority=3"
    ];
    loader.timeout = 0; # hides the boot menu; hold a key at boot to show it
  };

  # Use upstream latest kernel
  # boot.kernelPackages = pkgs.linuxPackages_latest;

  networking.hostName = "LOQ15Nix"; # Define your hostname.
  # networking.wireless.enable = true;  # Enables wireless support via wpa_supplicant.

  # activate dns
  networking.networkmanager.insertNameservers = [
    "1.1.1.1"
    "9.9.9.9"
  ];

  services.upower.enable = true;

  # Configure network proxy if necessary
  # networking.proxy.default = "http://user:password@proxy:port/";
  # networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";

  # Enable networking
  networking.networkmanager.enable = true;

  # Set your time zone.
  time.timeZone = "Asia/Jakarta";

  # Select internationalisation properties.
  i18n.defaultLocale = "en_US.UTF-8";

  # Enable the X11 windowing system.
  # You can disable this if you're only using the Wayland session.
  services.xserver.enable = true;

  # Configure keymap in X11
  services.xserver.xkb = {
    layout = "us";
    variant = "";
  };

  # Display manager
  services.displayManager.sddm = {
    enable = true;
    theme = "serpentarium";
    wayland.enable = true; # Optional: for Wayland sessions

    # Crucial for Qt6: Use the KDE/Qt6 build of SDDM to fix missing
    # cursors and module errors.
    package = pkgs.kdePackages.sddm;

    # Required dependencies for Qt6 themes
    extraPackages = [
      pkgs.kdePackages.qtsvg
      pkgs.kdePackages.qtdeclarative
      pkgs.kdePackages.qt5compat
    ];
  };

  # programs.qylock = {
  #   enable = true;
  #   theme = "material-you-dark"; # any directory name under the repo's themes/
  # };

  # Enable CUPS to print documents.
  services.printing.enable = true;

  # Enable sound with pipewire.
  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    # If you want to use JACK applications, uncomment this
    # jack.enable = true;
  };

  # Enable touchpad support (enabled default in most desktopManager).
  # services.libinput.enable = true;

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users."dimorgan" = {
    isNormalUser = true;
    description = "DiMorgan";
    shell = pkgs.zsh;
    extraGroups = [
      "networkmanager"
      "wheel"
    ];
  };

  # enable zsh
  programs.zsh = {
    enable = true;
    enableCompletion = true;
    autosuggestions.enable = true;
    syntaxHighlighting.enable = true;
    histSize = 10000;
    shellAliases = {
      ll = "ls -lah";
      rebuild = "sudo nixos-rebuild switch";
    };
    ohMyZsh = {
      enable = true;
      theme = "robbyrussell";
      plugins = [
        "git"
        "sudo"
      ];
    };
  };

  programs.starship.enable = true;

  fonts.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
    inter
    noto-fonts
    noto-fonts-color-emoji
  ];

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
    zoxide
    fzf
    fastfetch
    jq
    tldr
    lazygit
    zip
    unzip
    zsh
    kitty
    starship
    nvtopPackages.nvidia
    pciutils
    wl-clipboard
    tesseract
    # development
    python3
    uv
    nodejs
    gcc
    gnumake
    netbeans
    jdk25
    # office
    onlyoffice-desktopeditors
    libreoffice-qt6
    hunspell
    hunspellDicts.id_ID
    # gaming
    mangohud
    lutris
    heroic
    # login theme
    (callPackage ./serpentarium.nix { })
    # other
    inputs.zen-browser.packages.${pkgs.stdenv.hostPlatform.system}.default
    bitwarden-desktop
    qalculate-qt
    vesktop
    spotify
    zoom-us
    qdirstat
    grim
    slurp
    serpantinum.packages.${pkgs.stdenv.hostPlatform.system}.default
    serpantinum.packages.${pkgs.stdenv.hostPlatform.system}.ski
    nvidia-vaapi-driver
    matugen
    mpvpaper
    ryzenadj
    qt6.qtdeclarative
    brightnessctl
  ];

  # add gnome-keyring
  services.gnome.gnome-keyring.enable = true;
  security.pam.services.greetd.enableGnomeKeyring = true;

  security.polkit.enable = true;

  # disable xterm
  services.xserver.excludePackages = [ pkgs.xterm ];
  services.xserver.desktopManager.xterm.enable = false;

  # enable localsend
  programs.localsend.enable = true;

  programs.direnv.enable = true;
  #programs.nh = {
  #  enable = true;
  #  clean.enable = true;
  #  flake = "/etc/nixos/nixos-config"; # adjust to your config path
  #};

  # flatpak
  services.flatpak.enable = true;

  xdg.portal = {
    enable = true;
    extraPortals = [ pkgs.xdg-desktop-portal-gtk ];
  };

  qt = {
    enable = true;
    platformTheme = "gnome";
    style = "adwaita-dark";
  };

  environment.sessionVariables = {
    NIXOS_OZONE_WL = "1"; # Electron/Chromium apps use native Wayland
    LIBVA_DRIVER_NAME = "nvidia"; # VA-API via nvidia-vaapi-driver
    __GLX_VENDOR_LIBRARY_NAME = "nvidia";
    NVD_BACKEND = "direct";
    _JAVA_AWT_WM_NONREPARENTING = "1";
  };

  services.displayManager.defaultSession = "hyprland";

  # Laptop
  services.fwupd.enable = true;
  services.power-profiles-daemon.enable = true;
  services.thermald.enable = false;
  hardware.bluetooth.enable = true;
  services.fstrim.enable = true;
  zramSwap.enable = true;

  # Housekeeping
  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 14d";
  };
  nix.optimise.automatic = true;
  boot.loader.systemd-boot.configurationLimit = 10;

  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;

  # List packages installed in system profile.
  # You can use https://search.nixos.org/ to find more packages (and options).
  # environment.systemPackages = with pkgs; [
  #   vim # Do not forget to add an editor to edit configuration.nix! The Nano editor is also installed by default.
  #   wget
  # ];

  # Some programs need SUID wrappers, can be configured further or are
  # started in user sessions.
  # programs.mtr.enable = true;
  # programs.gnupg.agent = {
  #   enable = true;
  #   enableSSHSupport = true;
  # };

  # List services that you want to enable:

  # Enable the OpenSSH daemon.
  # services.openssh.enable = true;

  # Open ports in the firewall.
  # networking.firewall.allowedTCPPorts = [ ... ];
  # networking.firewall.allowedUDPPorts = [ ... ];
  # Or disable the firewall altogether.
  # networking.firewall.enable = false;

  # Copy the NixOS configuration file and link it from the resulting system
  # (/run/current-system/configuration.nix). This is useful in case you
  # accidentally delete configuration.nix.
  # system.copySystemConfiguration = true;

  # This option defines the first version of NixOS you have installed on this particular machine,
  # and is used to maintain compatibility with application data (e.g. databases) created on older NixOS versions.
  #
  # Most users should NEVER change this value after the initial install, for any reason,
  # even if you've upgraded your system to a new NixOS release.
  #
  # This value does NOT affect the Nixpkgs version your packages and OS are pulled from,
  # so changing it will NOT upgrade your system - see https://nixos.org/manual/nixos/stable/#sec-upgrading for how
  # to actually do that.
  #
  # This value being lower than the current NixOS release does NOT mean your system is
  # out of date, out of support, or vulnerable.
  #
  # Do NOT change this value unless you have manually inspected all the changes it would make to your configuration,
  # and migrated your data accordingly.
  #
  # For more information, see `man configuration.nix` or https://nixos.org/manual/nixos/stable/options#opt-system.stateVersion .
  system.stateVersion = "26.05"; # Did you read the comment?

}

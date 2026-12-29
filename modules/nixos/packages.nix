{ pkgs, inputs, ... }:

{
  # ───────────── Packages ─────────────
  environment.systemPackages = with pkgs; [
    # terminal tools
    vim
    wget
    htop
    ripgrep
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
    cava
    zk
    cmatrix
    cbonsai
    tty-clock

    # development
    python3
    uv
    nodejs
    gcc
    gnumake
    netbeans
    jdk25

    # desktop (niri session)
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

    # Icon
    papirus-icon-theme

    # gaming
    mangohud
    lutris
    heroic
    razer-cli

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
    inputs.freesmlauncher.packages.${pkgs.stdenv.hostPlatform.system}.freesmlauncher
    polychromatic
  ];
}

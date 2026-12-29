{ pkgs, ... }:

{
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

  programs.appimage = {
    enable = true;
    binfmt = true;
  };

  programs = {
    dconf.enable = true; # needed by home-manager dconf.settings without a DE
    zsh.enable = true;
    zoxide.enable = true;
    direnv.enable = true;
    localsend.enable = true;
    git = {
      enable = true;
      config.safe.directory = "/home/limerence/nixos-config";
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

  # Temporary
  documentation.doc.enable = false;
}

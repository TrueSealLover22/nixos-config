{ pkgs, config, ... }:

{
  home.packages = with pkgs; [
    neovim

    # LazyVim basics
    gcc
    gnumake
    unzip
    curl
    wget
    git
    ripgrep
    fd
    lazygit
    nodejs
    tree-sitter

    # Language servers, formatters, linters
    nixd
    nixfmt
    statix
    lua-language-server
    stylua
    google-java-format
    ruff
  ];

  home.sessionVariables.EDITOR = "nvim";
  home.shellAliases = {
    vi = "nvim";
    vim = "nvim";
  };

  xdg.configFile."nvim".source =
    config.lib.file.mkOutOfStoreSymlink "/home/limerence/nixos-config/home/nvim/config";
}

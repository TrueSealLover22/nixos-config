{ pkgs, config, ... }:

{
  home = {
    packages = with pkgs; [
      neovim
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

    sessionVariables.EDITOR = "nvim";
    shellAliases = {
      vi = "nvim";
      vim = "nvim";
    };
  };

  xdg.configFile."nvim".source =
    config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/nixos-config/modules/home/nvim/config";
}

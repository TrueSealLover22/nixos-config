# neovim.nix — Home Manager Neovim configuration
{ pkgs, ... }:

{
  programs.neovim = {
    enable = true;
    defaultEditor = true;
    viAlias = true;
    vimAlias = true;

    # Load your init.lua
    extraConfig = ''
      luafile ${./init.lua}
    '';

    plugins = with pkgs.vimPlugins; [
      base16-nvim
      lush-nvim
      zenbones-nvim

      # Treesitter with grammars built by Nix
      (nvim-treesitter.withPlugins (p: [
        p.nix
        p.lua
        p.java
        p.python
        p.bash
        p.json
        p.yaml
        p.toml
        p.markdown
        p.vim
        p.vimdoc
      ]))

      # Completion
      nvim-cmp
      cmp-nvim-lsp
      cmp-buffer
      cmp-path
      luasnip
      cmp_luasnip

      # Other plugins
      conform-nvim
      telescope-nvim
      plenary-nvim
      nvim-tree-lua
      nvim-web-devicons
      gitsigns-nvim
      lualine-nvim
      nvim-autopairs
      comment-nvim
      nvim-surround
      which-key-nvim
      vim-visual-multi
    ];
  };

  # Neovim dependencies and development tools
  home.packages = with pkgs; [
    nixd
    nixfmt
    statix
    lua-language-server
    stylua
    google-java-format
    ruff
  ];
}

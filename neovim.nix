# neovim.nix — system-wide Neovim as a NixOS module.
# Put it next to init.lua in /etc/nixos/nixos-config/ and add to your host's modules:
#   imports = [ ./neovim.nix ];
{ pkgs, ... }:

{
  programs.neovim = {
    enable = true;
    defaultEditor = true;
    viAlias = true;
    vimAlias = true;

    configure = {
      # Load init.lua straight from the Nix store; it changes with each rebuild
      customRC = ''
        luafile ${./init.lua}
      '';

      packages.myPlugins.start = with pkgs.vimPlugins; [
        lush-nvim
        zenbones-nvim

        # Treesitter with grammars built by Nix (no gcc / :TSUpdate needed)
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
  };

  # Tools Neovim shells out to (language servers, formatters, search)
  environment.systemPackages = with pkgs; [
    nixd # Nix language server
    nixfmt # Nix formatter (nixfmt-rfc-style on older nixpkgs)
    statix # Nix linter (optional)
    lua-language-server
    stylua
    google-java-format
    ruff
  ];
}

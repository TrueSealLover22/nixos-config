{ pkgs, ... }:

{
  programs.zsh = {
    enable = true;
    enableCompletion = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;

    defaultKeymap = "viins"; # same as `bindkey -v`

    history = {
      size = 10000;
      save = 10000;
      ignoreAllDups = true;
    };

    shellAliases = {
      nrs = "sudo nixos-rebuild switch --flake ~/nixos-config#LOQ15Nix";
      nrt = "sudo nixos-rebuild test --flake ~/nixos-config#LOQ15Nix";
      nrb = "sudo nixos-rebuild boot --flake ~/nixos-config#LOQ15Nix";
    };

    initContent = ''
      # Make Esc switch to normal mode instantly (default delay is 0.4s)
      KEYTIMEOUT=1

      # Cursor shape: block in normal mode, beam in insert mode
      function zle-keymap-select {
        if [[ $KEYMAP == vicmd ]] || [[ $1 == block ]]; then
          echo -ne '\e[2 q'
        else
          echo -ne '\e[6 q'
        fi
      }
      zle -N zle-keymap-select
      function zle-line-init { echo -ne '\e[6 q' }
      zle -N zle-line-init

      # Keep some useful emacs-style keys in insert mode
      bindkey '^A' beginning-of-line
      bindkey '^E' end-of-line
      bindkey '^R' history-incremental-search-backward
      bindkey '^P' up-history
      bindkey '^N' down-history
      bindkey '^?' backward-delete-char   # backspace works past insert start
      bindkey '^H' backward-delete-char

      # Edit the current command in $EDITOR (press v in normal mode)
      autoload -Uz edit-command-line
      zle -N edit-command-line
      bindkey -M vicmd 'v' edit-command-line

      # Search history with / and ? in normal mode
      bindkey -M vicmd '/' history-incremental-search-backward
      bindkey -M vicmd '?' history-incremental-search-forward

      # Accept autosuggestion with End / Ctrl+F in insert mode
      bindkey '^F' autosuggest-accept
    '';
  };
}

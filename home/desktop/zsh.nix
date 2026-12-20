{ ... }:

{
  programs.zsh = {
    enable = true;
    enableCompletion = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;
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
  };
}

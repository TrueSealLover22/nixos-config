{
  imports = [
    ./hardware-configuration.nix
    ../../modules/nixos
  ];

  # Do NOT change after the initial install.
  system.stateVersion = "26.05";
}

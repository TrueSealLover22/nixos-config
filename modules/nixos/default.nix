{ ... }:

{
  imports = [
    ./nix.nix
    ./boot.nix
    ./nvidia.nix
    ./networking.nix
    ./desktop.nix
    ./services.nix
    ./users.nix
    ./hardware.nix
    ./packages.nix
  ];
}

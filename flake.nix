{
  description = "limerence's NixOS config (LOQ15Nix)";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    awww.url = "git+https://codeberg.org/LGFae/awww";

    freesmlauncher.url = "github:FreesmTeam/FreesmLauncher";

    opencode.url = "github:anomalyco/opencode";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

  };

  outputs =
    {
      nixpkgs,
      home-manager,
      ...
    }@inputs:
    {
      nixosConfigurations.LOQ15Nix = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        specialArgs = { inherit inputs; };
        modules = [
          ./hosts/LOQ15Nix/default.nix
          home-manager.nixosModules.home-manager
          {
            home-manager = {
              useGlobalPkgs = true;
              useUserPackages = true;
              extraSpecialArgs = { inherit inputs; };
              backupFileExtension = "backup";
              users.limerence = import ./modules/home/default.nix;
            };
          }
        ];
      };
    };
}

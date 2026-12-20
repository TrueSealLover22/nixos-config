{
  description = "limerence's NixOS config (LOQ15Nix)";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    awww.url = "git+https://codeberg.org/LGFae/awww";

    freesmlauncher.url = "github:FreesmTeam/FreesmLauncher";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

  };

  outputs =
    {
      nixpkgs,
      home-manager,
      awww,
      freesmlauncher,
      ...
    }@inputs:
    {
      nixosConfigurations.LOQ15Nix = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        specialArgs = { inherit inputs freesmlauncher; };
        modules = [
          ./configuration.nix
          home-manager.nixosModules.home-manager
          {
            home-manager = {
              useGlobalPkgs = true;
              useUserPackages = true;
              extraSpecialArgs = { inherit inputs; };
              backupFileExtension = "backup";
              users.limerence = import ./home/home.nix;
            };
          }
        ];
      };
    };
}

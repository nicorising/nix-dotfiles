{
  description = "My Nix configuration files";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-26.11";
    nixpkgs-unstable.url = "github:nixos/nixpkgs/nixos-unstable";

    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nixvim = {
      url = "github:nix-community/nixvim/nixos-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nix-darwin = {
      url = "github:nix-darwin/nix-darwin/nix-darwin-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    mac-app-util.url = "github:hraban/mac-app-util";
  };

  outputs =
    {
      nixpkgs,
      nixpkgs-unstable,
      home-manager,
      nixvim,
      nix-darwin,
      mac-app-util,
      ...
    }:

    let
      commonModule = {
        nixpkgs.config.allowUnfree = true;
        nixpkgs.overlays = [
          (final: prev: {
            unstable = import nixpkgs-unstable {
              inherit (prev.stdenv.hostPlatform) system;
              config.allowUnfree = true;
            };
          })
        ];

        home-manager = {
          useGlobalPkgs = true;
          useUserPackages = true;
          extraSpecialArgs.flakeNixpkgs = nixpkgs;
          sharedModules = [ nixvim.homeModules.nixvim ];
        };
      };
    in
    {
      nixosConfigurations.nicotop = nixpkgs.lib.nixosSystem {
        modules = [
          ./linux/configuration.nix
          commonModule
          home-manager.nixosModules.home-manager
          { home-manager.users.nico.imports = [ ./linux/home.nix ]; }
        ];
      };

      darwinConfigurations.nicoworktop = nix-darwin.lib.darwinSystem {
        modules = [
          ./darwin/configuration.nix
          commonModule
          home-manager.darwinModules.home-manager
          mac-app-util.darwinModules.default
          {
            home-manager.users.nrising.imports = [
              ./darwin/home.nix
              mac-app-util.homeManagerModules.default
            ];
          }
        ];
      };
    };
}

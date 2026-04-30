{
  description = "Nix configuration";

  inputs = {
    # Specify the source of Home Manager and Nixpkgs.
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nix-darwin = {
      url = "github:nix-darwin/nix-darwin/master";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    inputs@{ nixpkgs, home-manager, nix-darwin, ... }:
    let

      system = "aarch64-darwin";
      username = "haruto";
      homeDirectory = "/Users/haruto";

      pkgs = import nixpkgs {
        inherit system;
        config.allowUnfree = true;
      };

      mkDarwinConfig = configName: modules:
        nix-darwin.lib.darwinSystem {
          inherit system;

          specialArgs = {
            inherit username homeDirectory configName;
          };

          modules = modules ++ [
            home-manager.darwinModules.home-manager
            {
              home-manager.useGlobalPkgs = true;
              home-manager.useUserPackages = true;
              home-manager.users.${username} = import ./nix/home.nix;
              home-manager.extraSpecialArgs = {
                inherit username homeDirectory configName;
              };
            }
          ];
        };
    in
    {
      homeConfigurations.${username} =
        home-manager.lib.homeManagerConfiguration {
          inherit pkgs;
          modules = [ ./nix/home.nix ];
          extraSpecialArgs = {
            inherit username homeDirectory;
          };
        };

      darwinConfigurations = {
        lab = mkDarwinConfig "lab" [
          ./nix/darwin.nix
        ];

        # 将来追加するなら
        # private = mkDarwinConfig "private" [
        #   ./nix/darwin.nix
        #   ./nix/modules/private.nix
        # ];
      };
    };
}

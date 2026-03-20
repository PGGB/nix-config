{
  inputs = {
    # Nixpkgs
    nixpkgs.url = "github:nixos/nixpkgs/nixos-25.11";
    nixpkgs-darwin.url = "github:nixos/nixpkgs/nixpkgs-25.11-darwin";
    nixpkgs-unstable.url = "github:nixos/nixpkgs/nixos-unstable";

    # Niri
    niri.url = "github:sodiboo/niri-flake";

    # Noctalia
    noctalia = {
      url = "github:noctalia-dev/noctalia-shell";
      inputs.nixpkgs.follows = "nixpkgs-unstable";
    };

    # dms
    dms = {
      url = "github:AvengeMedia/DankMaterialShell/stable";
      inputs.nixpkgs.follows = "nixpkgs-unstable";
    };

    # Home Manager
    home-manager.url = "github:nix-community/home-manager/release-25.11";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";

    # Home Manager
    home-manager-darwin.url = "github:nix-community/home-manager/release-25.11";
    home-manager-darwin.inputs.nixpkgs.follows = "nixpkgs-darwin";

    # nix-darwin
    nix-darwin.url = "github:nix-darwin/nix-darwin/nix-darwin-25.11";
    nix-darwin.inputs.nixpkgs.follows = "nixpkgs-darwin";

    # solaar
    solaar = {
      url = "https://flakehub.com/f/Svenum/Solaar-Flake/*.tar.gz";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # NixOS-WSL
    nixos-wsl.url = "github:nix-community/NixOS-WSL/main";
  };

  outputs =
    {
      nixpkgs,
      nixpkgs-unstable,
      nixpkgs-darwin,
      home-manager,
      home-manager-darwin,
      nix-darwin,
      nixos-wsl,
      ...
    }@inputs:
    {
      # NixOS configuration entrypoint
      # Available through 'nixos-rebuild --flake .#your-hostname'
      nixosConfigurations =
        let
          user = "danieln";
        in
        {
          nixos = nixpkgs.lib.nixosSystem rec {
            system = "x86_64-linux";
            specialArgs = {
              inherit inputs;
              pkgs-unstable = import nixpkgs-unstable {
                inherit system;
                config.allowUnfree = true;
              };
              vars = {
                user = user;
                type = "nixos";
              };
            };

            modules = [
              ./nixos/main/configuration.nix
              home-manager.nixosModules.home-manager
              {
                home-manager.useGlobalPkgs = true;
                home-manager.useUserPackages = true;
                home-manager.users.${user} = ./home-manager/home_nixos.nix;
                home-manager.extraSpecialArgs = specialArgs;
              }
            ];
          };
          nixos-macvm = nixpkgs.lib.nixosSystem rec {
            system = "aarch64-linux";
            specialArgs = {
              inherit inputs;
              pkgs-unstable = import nixpkgs-unstable {
                inherit system;
                config.allowUnfree = true;
              };
              vars = {
                user = user;
                type = "nixos";
              };
            };

            modules = [
              ./nixos/macvm/configuration.nix
              home-manager.nixosModules.home-manager
              {
                home-manager.useGlobalPkgs = true;
                home-manager.useUserPackages = true;
                home-manager.users.${user} = ./home-manager/home_macvm.nix;
                home-manager.extraSpecialArgs = specialArgs;
              }
            ];
          };
          nixos-wsl-work = nixpkgs-unstable.lib.nixosSystem rec {
            system = "x86_64-linux";
            specialArgs = {
              inherit inputs;
              pkgs-unstable = import nixpkgs-unstable {
                inherit system;
                config.allowUnfree = true;
              };
              vars = {
                user = user;
                type = "nixos";
              };
            };
            modules = [
              ./nixos/wsl-work/configuration.nix
              home-manager.nixosModules.home-manager
              {
                home-manager.useGlobalPkgs = true;
                home-manager.useUserPackages = true;
                home-manager.users.${user} = ./home-manager/home_wsl.nix;
                home-manager.extraSpecialArgs = specialArgs;
              }
            ];
          };
        };

      # Build darwin flake using:
      # $ darwin-rebuild build --flake .#your-hostname
      darwinConfigurations =
        let
          user = "danielnagel";
        in
        {
          "Daniels-MacBook-Air" = nix-darwin.lib.darwinSystem rec {
            system = "aarch64-darwin";
            pkgs = nixpkgs-darwin.legacyPackages.aarch64-darwin;
            specialArgs = {
              inherit inputs;
              pkgs-unstable = import nixpkgs-unstable {
                inherit system;
                config.allowUnfree = true;
              };
              vars = {
                user = user;
                type = "darwin";
              };
            };

            modules = [
              ./darwin/configuration.nix
              home-manager-darwin.darwinModules.home-manager
              {
                home-manager.useGlobalPkgs = true;
                home-manager.users.${user} = ./home-manager/home_darwin.nix;
                home-manager.extraSpecialArgs = specialArgs;
              }
            ];
          };
        };
      homeConfigurations = {
        "danieln@work-wsl" = home-manager.lib.homeManagerConfiguration rec {
          system = "x86_64-linux";
          pkgs = nixpkgs.legacyPackages.x86_64-linux;

          extraSpecialArgs = {
            inherit inputs;

            pkgs-unstable = import nixpkgs-unstable {
              inherit system;
              config.allowUnfree = true;
            };
            vars = {
              user = "danieln";
              type = "wsl";
            };
          };

          modules = [ home-manager/home_wsl.nix ];
        };
      };
    };
}

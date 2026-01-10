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

    # Home Manager
    home-manager.url = "github:nix-community/home-manager/release-25.11";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";

    # Home Manager
    home-manager-darwin.url = "github:nix-community/home-manager/release-25.11";
    home-manager-darwin.inputs.nixpkgs.follows = "nixpkgs-darwin";

    # nix-darwin
    nix-darwin.url = "github:nix-darwin/nix-darwin/nix-darwin-25.11";
    nix-darwin.inputs.nixpkgs.follows = "nixpkgs-darwin";
  };

  outputs =
    {
      nixpkgs,
      nixpkgs-darwin,
      home-manager,
      home-manager-darwin,
      nix-darwin,
      ...
    }@inputs:
    {
      # NixOS configuration entrypoint
      # Available through 'nixos-rebuild --flake .#your-hostname'
      nixosConfigurations = {
        nixos = nixpkgs.lib.nixosSystem {
          system = "x86_64-linux";
          specialArgs = { inherit inputs; };

          # > Our main nixos configuration file <
          modules = [
            ./nixos/configuration.nix
            home-manager.nixosModules.home-manager
            {
              home-manager.useGlobalPkgs = true;
              home-manager.useUserPackages = true;
              home-manager.users.danieln = ./home-manager/nixos/home.nix;

              # Optionally, use home-manager.extraSpecialArgs to pass
              # arguments to home.nix
            }
          ];
        };
      };

      # Build darwin flake using:
      # $ darwin-rebuild build --flake .#your-hostname
      darwinConfigurations = {
        "Daniels-MacBook-Air" = nix-darwin.lib.darwinSystem {
          system = "aarch64-darwin";
          specialArgs = { inherit inputs; };
          pkgs = nixpkgs-darwin.legacyPackages.aarch64-darwin;

          modules = [
            ./darwin/configuration.nix
            home-manager-darwin.darwinModules.home-manager
            {
              home-manager.users.danielnagel = ./home-manager/darwin/home.nix;

              # Optionally, use home-manager.extraSpecialArgs to pass
              # arguments to home.nix
            }
          ];
        };
      };

      # Standalone home-manager configuration entrypoint
      # Available through 'home-manager --flake .#your-username@your-hostname'
      # homeConfigurations = {
      #   "danielnagel@Daniels-Macbook-Air" = home-manager-darwin.lib.homeManagerConfiguration {
      #     # Home-manager requires 'pkgs' instance
      #     pkgs = nixpkgs-darwin.legacyPackages.aarch64-darwin;
      #     extraSpecialArgs = {inherit inputs;};
      #     # > Our main home-manager configuration file <
      #     modules = [
      #       ./home-manager/darwin/home.nix
      #     ];
      #   };
      # };
    };
}

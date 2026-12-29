{
  outputs =
    { self, ... }@flakeArgs:
    let
      inputs = (import ./.tack) {
        overrides = flakeArgs.tackOverrides or { };
      };
      denix = inputs.denix;
      lib = inputs.nixpkgs.lib;

      # CI targets: native toplevels for each system we build in GitHub Actions.
      # The workflow builds `.#checks.<system>` via `nix-fast-build`.
      mkChecks = system:
        let
          forSystem = set:
            lib.filterAttrs (_: cfg: cfg.pkgs.stdenv.hostPlatform.system == system) set;
          attrName = kind: name:
            "check-${kind}-${builtins.replaceStrings [ "@" ] [ "-" ] name}";
        in
        (lib.mapAttrs' (
          name: cfg: lib.nameValuePair (attrName "nixos" name) cfg.config.system.build.toplevel
        ) (forSystem self.nixosConfigurations))
        // (lib.mapAttrs' (
          name: cfg: lib.nameValuePair (attrName "darwin" name) cfg.config.system.build.toplevel
        ) (forSystem self.darwinConfigurations))
        // (lib.mapAttrs' (
          name: hm: lib.nameValuePair (attrName "home" name) hm.activationPackage
        ) (forSystem self.homeConfigurations));
      mkConfigurations =
        moduleSystem:
        denix.lib.configurations {
          inherit moduleSystem;
          homeManagerUser = "danieln";

          paths = [
            ./modules
          ]
          ++ {
            nixos = [ ./hosts/nixos ];
            darwin = [ ./hosts/darwin ];
            home = [ ./hosts ];
          }
          .${moduleSystem};

          extensions = with denix.lib.extensions; [
            args
            (base.withConfig {
              args.enable = true;
              rices.enable = false;

              hosts.features = {
                features = [
                  "cli"
                  "gui"
                  "games"
                  "work"
                ];
              };

              hosts.type.types = [
                "desktop"
                "laptop"
                "server"
                "wsl"
              ];
            })
          ];

          specialArgs = {
            inherit inputs moduleSystem;
          };
        };
    in
    {
      nixosConfigurations = mkConfigurations "nixos";
      homeConfigurations = mkConfigurations "home";
      darwinConfigurations = mkConfigurations "darwin";
      checks = {
        x86_64-linux = mkChecks "x86_64-linux";
        aarch64-darwin = mkChecks "aarch64-darwin";
      };
    };
}

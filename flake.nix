{
  outputs =
    { self, ... }@flakeArgs:
    let
      inputs = (import ./.tack) {
        overrides = flakeArgs.tackOverrides or { };
      };
      denix = inputs.denix;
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
    };
}

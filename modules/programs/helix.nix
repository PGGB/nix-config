{
  delib,
  pkgs,
  homeconfig,
  lib,
  host,
  moduleSystem,
  ...
}:
delib.module {
  name = "programs.helix";

  options = delib.singleEnableOption host.cliFeatured;

  home.ifEnabled =
    { name, ... }:
    {
      home.sessionVariables = {
        EDITOR = "hx";
        VISUAL = "hx";
      };

      programs.helix = {
        enable = true;
        settings = {
          theme = "catppuccin_macchiato";
          keys.insert = {
            "C-[" = "normal_mode";
          };
          editor = {
            line-number = "relative";
            true-color = true;
          };
        };
        extraPackages = with pkgs; [ nixd ];
        languages = {
          language = [
            {
              name = "nix";
              auto-format = true;
            }
          ];
          language-server = {
            nixd = {
              command = "nixd";
              args = [ "--semantic-tokens=true" ];
              config.nixd =
                let
                  homeDirectory = homeconfig.home.homeDirectory;
                  myFlake = ''(builtins.getFlake "${homeDirectory}/nix-config")'';
                  type =
                    {
                      "nixos" = "nixosConfigurations";
                      "darwin" = "darwinConfigurations";
                      "home" = "homeConfigurations";
                    }
                    .${moduleSystem};
                  nixosOpts = "${myFlake}.${type}.${name}.options";
                in
                {
                  nixpkgs.expr = "import ${myFlake}.inputs.nixpkgs { }";
                  formatting.command = [ "${lib.getExe pkgs.nixfmt-rfc-style}" ];

                  options = {
                    nixos.expr = nixosOpts;
                    home-manager.expr = "${nixosOpts}.home-manager.users.type.getSubOptions []";
                  };
                };
            };
          };
        };
      };
    };
}

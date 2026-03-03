{
  pkgs,
  osConfig,
  lib,
  vars,
  ...
}:
{
  home.sessionVariables = {
    EDITOR = "hx";
  };

  programs.helix = {
    enable = true;

    settings = {
      theme = "catppuccin_frappe";

      keys.insert = {
        "C-[" = "normal_mode";
      };

      editor = {
        line-number = "relative";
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
              homeDirectory = osConfig.home-manager.users.${vars.user}.home.homeDirectory;
              myFlake = ''(builtins.getFlake "${homeDirectory}/nix-config")'';
              hostName = osConfig.networking.hostName;
              configType = if vars.type == "nixos" then "nixosConfigurations" else "darwinConfigurations";
              nixosOpts = "${myFlake}.${configType}.${hostName}.options";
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
}

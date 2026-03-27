{
  pkgs,
  config,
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
              homeDirectory = config.home.homeDirectory;
              myFlake = ''(builtins.getFlake "${homeDirectory}/nix-config")'';
              nixosOpts = "${myFlake}.${vars.type}.${vars.hostname}.options";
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

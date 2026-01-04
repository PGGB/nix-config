{
  pkgs,
  osConfig,
  lib,
  ...
}:
{
  programs.helix = {
    enable = true;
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
              myFlake = ''(builtins.getFlake "/etc/nixos")'';
              nixosOpts = "${myFlake}.nixosConfigurations.${osConfig.networking.hostName}.options";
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

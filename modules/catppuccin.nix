{ delib, inputs, ... }:
let
  flavor = "macchiato";
in
delib.module {
  name = "catppuccin";

  options = delib.singleEnableOption true;

  nixos.always.imports = [ inputs.catppuccin.nixosModules.catppuccin ];
  home.always.imports = [ inputs.catppuccin.homeModules.catppuccin ];

  nixos.ifEnabled = {
    catppuccin = {
      enable = true;
      inherit flavor;
      cache.enable = true;
    };
  };

  home.ifEnabled = {
    catppuccin = {
      enable = true;
      inherit flavor;
      cache.enable = true;
    };
  };
}

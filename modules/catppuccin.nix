{
  delib,
  pkgs,
  inputs,
  ...
}:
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
      autoEnable = true;
      inherit flavor;
      cache.enable = true;

      sources = inputs.catppuccin.packages.${pkgs.stdenv.hostPlatform.system}.overrideScope (
        _: _: {
          whiskers = pkgs.catppuccin-whiskers;
        }
      );
    };
  };

  home.ifEnabled = {
    catppuccin = {
      enable = true;
      autoEnable = true;
      inherit flavor;
      cache.enable = true;

      sources = inputs.catppuccin.packages.${pkgs.stdenv.hostPlatform.system}.overrideScope (
        _: _: {
          whiskers = pkgs.catppuccin-whiskers;
        }
      );
    };
  };
}

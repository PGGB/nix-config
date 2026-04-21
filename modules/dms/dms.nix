{
  delib,
  inputs,
  pkgs,
  lib,
  moduleSystem,
  ...
}:
let
  pkgs-unstable = inputs.nixpkgs-unstable.legacyPackages.${pkgs.stdenv.hostPlatform.system};
in
delib.module {
  name = "dms";

  options = delib.singleEnableOption false;

  home.always = {
    # workaround to build darwinConfigurations
    imports = lib.optionals (moduleSystem != "darwin") [
      inputs.dms.homeModules.dank-material-shell
      inputs.dms.homeModules.niri
    ];
  };

  home.ifEnabled = {
    programs.dank-material-shell = {
      enable = true;
      dgop.package = pkgs-unstable.dgop;
      systemd = {
        enable = true;
        restartIfChanged = true;
      };
      niri.includes.enable = false;
    };
  };
}

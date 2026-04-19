{
  delib,
  inputs,
  pkgs,
  ...
}:
let
  pkgs-unstable = inputs.nixpkgs-unstable.legacyPackages.${pkgs.stdenv.hostPlatform.system};
in
delib.module {
  name = "dms";

  options = delib.singleEnableOption false;

  home.ifEnabled = {
    imports = [
      inputs.dms.homeModules.dank-material-shell
      inputs.dms.homeModules.niri
    ];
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

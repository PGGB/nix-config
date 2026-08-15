{
  delib,
  inputs,
  lib,
  moduleSystem,
  ...
}:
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
      systemd = {
        enable = true;
        restartIfChanged = true;
      };
      niri.includes.enable = false;
    };
  };
}

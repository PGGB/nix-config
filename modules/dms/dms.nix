{
  delib,
  pkgs-unstable,
  ...
}:
delib.module {
  name = "dms";

  options = delib.singleEnableOption false;

  nixos.ifEnabled = {
    programs.dms-shell = {
      enable = true;
      package = pkgs-unstable.dms-shell;
      systemd = {
        enable = true;
        restartIfChanged = true;
      };
    };
  };
}

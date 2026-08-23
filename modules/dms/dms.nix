{
  delib,
  ...
}:
delib.module {
  name = "dms";

  options = delib.singleEnableOption false;

  nixos.ifEnabled = {
    programs.dms-shell = {
      enable = true;
      systemd = {
        enable = true;
        restartIfChanged = true;
      };
    };
  };
}

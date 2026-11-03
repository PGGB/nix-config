{
  delib,
  ...
}:
delib.module {
  name = "dux";

  options = delib.singleEnableOption false;

  nixos.ifEnabled = {
    programs.dux-shell = {
      enable = true;
      systemd = {
        enable = true;
        restartIfChanged = true;
      };
    };
  };
}

{ delib, ... }:
delib.module {
  name = "noctalia";

  options = delib.singleEnableOption false;

  home.ifEnabled = {
    programs.noctalia = {
      enable = true;
      systemd.enable = true;
    };
  };
}

{ delib, ... }:
delib.module {
  name = "services.easyeffects";

  options = delib.singleEnableOption false;

  nixos.ifEnabled = {
    programs.dconf.enable = true;
  };

  home.ifEnabled = {
    services.easyeffects = {
      enable = true;
    };
  };
}

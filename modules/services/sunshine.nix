{ delib, ... }:
delib.module {
  name = "services.sunshine";

  options = delib.singleEnableOption false;

  nixos.ifEnabled = {
    services.sunshine = {
      enable = true;
      openFirewall = true;
      capSysAdmin = true;
    };
  };
}

{ delib, pkgs, ... }:
delib.module {
  name = "services.samba";

  options = delib.singleEnableOption false;

  nixos.ifEnabled = {
    services.samba = {
      package = pkgs.samba4Full;
      usershares.enable = true;
      enable = true;
      openFirewall = true;
    };
    services.samba-wsdd = {
      enable = true;
      openFirewall = true;
    };
  };
}

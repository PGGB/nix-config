{ delib, ... }:
delib.module {
  name = "services.jankyborders";

  options = delib.singleEnableOption false;

  darwin.ifEnabled = {
    services.jankyborders = {
      enable = true;
      active_color = "0xFFFFFFFF";
      inactive_color = "0xFF363A4F";
      width = 6.0;

      blacklist = [
        "Steam"
        "Steam Helper"
      ];
    };
  };
}

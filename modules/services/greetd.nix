{ delib, ... }:
delib.module {
  name = "services.greetd";

  options = delib.singleEnableOption false;

  nixos.ifEnabled = {
    services.greetd = {
      enable = true;
      settings = rec {
        initial_session = {
          command = "niri-session";
          user = "danieln";
        };
        default_session = initial_session;
      };
    };
  };
}

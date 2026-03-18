{ vars, ... }:
{
  services.greetd = {
    enable = true;

    settings = rec {
      initial_session = {
        command = "niri-session";
        user = vars.user;
      };
      default_session = initial_session;
    };
  };
}

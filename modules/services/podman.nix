{ delib, ... }:
delib.module {
  name = "services.podman";

  options = delib.singleEnableOption false;

  home.ifEnabled = {
    services.podman.enable = true;
  };
}

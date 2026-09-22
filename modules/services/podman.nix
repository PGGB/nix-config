{ delib, host, ... }:
delib.module {
  name = "services.podman";

  options = delib.singleEnableOption host.workFeatured;

  home.ifEnabled = {
    services.podman.enable = true;
  };
}

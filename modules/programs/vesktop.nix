{ delib, host, ... }:
delib.module {
  name = "programs.vesktop";

  options = delib.singleEnableOption (host.guiFeatured && !host.workFeatured);

  home.ifEnabled = {
    programs.vesktop.enable = true;
  };
}

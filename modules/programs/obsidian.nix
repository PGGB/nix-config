{ delib, host, ... }:
delib.module {
  name = "programs.obsidian";

  options = delib.singleEnableOption host.guiFeatured;

  home.ifEnabled = {
    programs.obsidian.enable = true;
  };
}

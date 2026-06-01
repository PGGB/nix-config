{ delib, host, ... }:
delib.module {
  name = "programs.opam";

  options = delib.singleEnableOption host.cliFeatured;

  home.ifEnabled = {
    programs.opam = {
      enable = true;
      enableZshIntegration = true;
    };
  };
}

{ delib, host, ... }:
delib.module {
  name = "programs.atuin";

  options = delib.singleEnableOption host.cliFeatured;

  home.ifEnabled = {
    programs.atuin = {
      enable = true;
      enableZshIntegration = true;
      enableNushellIntegration = true;
      flags = [ "--disable-up-arrow" ];
    };
  };
}

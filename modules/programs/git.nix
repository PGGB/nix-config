{ delib, host, ... }:
delib.module {
  name = "programs.git";

  options = delib.singleEnableOption (!host.workFeatured);

  home.ifEnabled = {
    programs.git = {
      enable = true;
      settings = {
        user = {
          name = "Daniel Nagel";
          email = "grizzlyschaf@gmail.com";
        };
        pull.rebase = true;
        init.defaultBranch = "main";
      };
    };
  };
}

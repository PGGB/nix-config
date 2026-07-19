{ delib, ... }:
delib.module {
  name = "programs.git";

  options = delib.singleEnableOption true;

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

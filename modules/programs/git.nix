{ delib, ... }:
delib.module {
  name = "programs.git";

  options = delib.singleEnableOption true;

  home.always.programs.git.enable = true;

  home.ifEnabled = {
    programs.git = {
      settings = {
        user = {
          name = "Daniel Nagel";
          email = "grizzlyschaf@gmail.com";
        };
        pull.rebase = true;
      };
    };
  };
}

{
  delib,
  host,
  ...
}:
delib.module {
  name = "programs.jujutsu";

  options = delib.singleEnableOption (!host.workFeatured);

  home.ifEnabled = {
    programs.jujutsu = {
      enable = true;
      settings = {
        user = {
          name = "Daniel Nagel";
          email = "grizzlyschaf@gmail.com";
        };

        ui.default-command = "log";
      };
    };
  };
}

{
  delib,
  host,
  pkgs,
  ...
}:
delib.module {
  name = "programs.git";

  options = delib.singleEnableOption (!host.workFeatured);

  home.ifEnabled = {
    home.packages = [ pkgs.git-crypt ];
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

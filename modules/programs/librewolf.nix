{ delib, host, ... }:
delib.module {
  name = "programs.librewolf";

  options = delib.singleEnableOption host.guiFeatured;

  home.ifEnabled = {
    programs.librewolf = {
      enable = true;
      settings = {
        "identity.fxaccounts.enabled" = true;
        "browser.startup.page" = 3;
      };
      policies = {
        SearchEngines = {
          Default = "Startpage";
        };
      };
    };
  };
}

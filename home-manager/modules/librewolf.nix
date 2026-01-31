{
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
}

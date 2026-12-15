{ delib, homeManagerUser, ... }:
delib.module {
  name = "services.sunshine";

  options = delib.singleEnableOption false;

  nixos.ifEnabled = {
    services.sunshine = {
      enable = true;
      openFirewall = true;
      capSysAdmin = true;

      settings = {
        capture = "wlr";
        output_name = "sunshine";
        global_prep_cmd = ''[{"do":"/home/${homeManagerUser}/.config/sunshine/umbriel-output.sh create","undo":"/home/${homeManagerUser}/.config/sunshine/umbriel-output.sh remove"}]'';
      };
    };
  };

  home.ifEnabled = {
    xdg.configFile."sunshine/umbriel-output.sh" = {
      source = ./umbriel-output.sh;
      executable = true;
    };
  };
}

{ delib, host, ... }:
delib.module {
  name = "programs.nushell";

  options = delib.singleEnableOption host.cliFeatured;

  home.ifEnabled = {
    programs.nushell = {
      enable = true;
      settings = {
        show_banner = false;
      };
    };

    programs.bash = {
      enable = true;
      initExtra = ''
        if ! [ "$TERM" = "dumb" ] && [ -z "$BASH_EXECUTION_STRING" ]; then
          exec nu
        fi
      '';
    };

    programs.nix-your-shell = {
      enable = true;
      enableNushellIntegration = true;
    };
  };
}

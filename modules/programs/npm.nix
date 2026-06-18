{ delib, pkgs, ... }:
delib.module {
  name = "programs.npm";

  options = delib.singleEnableOption false;

  home.ifEnabled = {
    home = {
      packages = [ pkgs.nodejs ];

      file = {
        ".npmrc" = {
          enable = true;
          text = ''
            prefix=~/.local/share/npm/global
          '';
        };
      };

      sessionPath = [ "$HOME/.local/share/npm/global/bin" ];
    };
  };
}

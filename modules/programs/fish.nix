{
  delib,
  host,
  pkgs,
  ...
}:
delib.module {
  name = "programs.fish";

  options = delib.singleEnableOption host.cliFeatured;

  home.ifEnabled = {
    programs.fish = {
      enable = true;

      plugins =
        with pkgs.fishPlugins;
        map
          (plugin: {
            inherit (plugin) src;
            name = plugin.pname;
          })
          [
            # hydro
            pure
            # tide

            autopair
            done
            fish-you-should-use
            forgit

          ]
        ++ [
          {
            name = "replay";
            src = pkgs.fetchFromGitHub {
              owner = "jorgebucaran";
              repo = "replay.fish";
              rev = "d2ecacd3fe7126e822ce8918389f3ad93b14c86c";
              sha256 = "sha256-TzQ97h9tBRUg+A7DSKeTBWLQuThicbu19DHMwkmUXdg=";
            };
          }
        ];

      interactiveShellInit = ''
        set -g fish_greeting ""
      '';
    };

    programs.nix-your-shell.enable = true;
  };

  nixos.ifEnabled = {
    programs.fish.enable = true;
  };

  darwin.ifEnabled = {
    programs.fish.enable = true;
  };
}

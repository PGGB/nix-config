{
  delib,
  host,
  inputs,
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
            fish-you-should-use
            forgit

          ]
        ++ [
          {
            name = "replay";
            src = inputs.fish-replay;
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

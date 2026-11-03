{
  delib,
  pkgs,
  host,
  ...
}:
delib.module {
  name = "programs.devenv";

  options = delib.singleEnableOption host.cliFeatured;

  home.ifEnabled = {
    home.packages = with pkgs; [
      devenv
    ];

    home.file.".cache/devenv/hook.nu".text = builtins.readFile (
      pkgs.runCommandLocal "devenvhook" {
        nativeBuildInputs = [ pkgs.devenv ];
      } "devenv hook nu > $out"
    );

    programs.zsh = {
      initContent = "eval \"$(devenv hook zsh)\"";
      sessionVariables.DEVENV_SHELL_TYPE = "zsh";
    };

    programs.fish = {
      shellInit = ''
        devenv hook fish | source
        set -gx DEVENV_SHELL_TYPE fish
      '';
    };
  };
}

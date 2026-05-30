{
  delib,
  host,
  pkgs-unstable,
  ...
}:
delib.module {
  name = "programs.devenv";

  options = delib.singleEnableOption host.cliFeatured;

  home.ifEnabled = {
    home.packages = [ pkgs-unstable.devenv ];

    home.file.".cache/devenv/hook.nu".text = builtins.readFile (
      pkgs-unstable.runCommandLocal "devenvhook" {
        nativeBuildInputs = [ pkgs-unstable.devenv ];
      } "devenv hook nu > $out"
    );

    programs.zsh = {
      initContent = "eval \"$(devenv hook zsh)\"";
      sessionVariables.DEVENV_SHELL_TYPE = "zsh";
    };
  };
}

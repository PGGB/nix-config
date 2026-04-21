{
  delib,
  host,
  pkgs-unstable,
  ...
}:
delib.module {
  name = "programs.direnv";

  options = delib.singleEnableOption host.cliFeatured;

  home.ifEnabled = {
    programs.direnv = {
      enable = true;
      package = pkgs-unstable.direnv;
      enableNushellIntegration = true;
      enableZshIntegration = true;

      nix-direnv.enable = true;

      stdlib = ''
        layout_uv() {
          if [[ -d ".venv" ]]; then
              VIRTUAL_ENV="$(pwd)/.venv"
          fi

          if [[ -z $VIRTUAL_ENV || ! -d $VIRTUAL_ENV ]]; then
              log_status "No virtual environment exists. Executing \`uv venv\` to create one."
              uv venv
              VIRTUAL_ENV="$(pwd)/.venv"
          fi

          if [ -d ".venv/bin" ]; then
              PATH_add .venv/bin
          elif [ -d ".venv/Scripts" ]; then
              PATH_add .venv/Scripts
          fi
          export UV_ACTIVE=1  # or VENV_ACTIVE=1
          export VIRTUAL_ENV
        }
      '';
    };
  };
}

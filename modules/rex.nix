{ delib, inputs, ... }:
delib.module {
  name = "rex";

  options = delib.singleEnableOption false;

  home.always.imports = [ inputs.rex.homeManagerModules.default ];

  home.ifEnabled = {
    programs.rex.enable = true;
    services.rex = {
      enable = true;
      tailscale.enable = true;
    };
  };
}

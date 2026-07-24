{ delib, pkgs, ... }:
delib.module {
  name = "programs.kubernetes";

  options = delib.singleEnableOption false;

  home.ifEnabled = {
    home.packages = with pkgs; [
      kubectl
      k9s
      (wrapHelm kubernetes-helm {
        plugins = with pkgs.kubernetes-helmPlugins; [
          helm-secrets
          helm-diff
        ];
      })
    ];
  };
}

{
  delib,
  pkgs,
  host,
  ...
}:
delib.module {
  name = "programs.kubernetes";

  options = delib.singleEnableOption host.workFeatured;

  home.ifEnabled = {
    home.packages = with pkgs; [
      kubectl
      (wrapHelm kubernetes-helm {
        plugins = with pkgs.kubernetes-helmPlugins; [
          helm-secrets
          helm-diff
        ];
      })
      sops
    ];

    programs.k9s.enable = true;
  };
}

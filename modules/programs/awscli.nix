{
  delib,
  pkgs,
  host,
  ...
}:
delib.module {
  name = "programs.awscli";

  options = delib.singleEnableOption host.workFeatured;

  home.ifEnabled = {
    programs.awscli.enable = true;

    programs.fish.plugins = [
      {
        name = "aws";
        src = pkgs.fishPlugins.aws;
      }
    ];
  };
}

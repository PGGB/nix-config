{
  delib,
  pkgs,
  host,
  ...
}:
delib.module {
  name = "programs.tack";

  options = delib.singleEnableOption host.cliFeatured;

  nixos.ifEnabled = {
    programs.tack = {
      enable = true;
      nixConfTokens = true;
    };
  };

  home.ifEnabled = {
    home.packages = [ pkgs.tack ];
  };
}

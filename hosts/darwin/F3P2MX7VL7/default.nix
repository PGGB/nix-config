{
  delib,
  pkgs,
  ...
}:
delib.host {
  name = "F3P2MX7VL7";
  system = "aarch64-darwin";
  type = "laptop";
  homeManagerUser = "BA28454";

  features = [
    "cli"
    "gui"
    "work"
  ];

  home = {
    home.packages = with pkgs; [
      nodejs
      secretive
    ];
  };
}

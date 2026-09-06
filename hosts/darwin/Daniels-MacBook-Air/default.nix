{
  delib,
  ...
}:
delib.host {
  name = "Daniels-MacBook-Air";
  system = "aarch64-darwin";
  type = "laptop";

  features = [
    "cli"
    "gui"
  ];

  myconfig = {
    programs._1password.enable = true;
  };

  darwin = {
    networking.hostName = "Daniels-MacBook-Air";
  };
}

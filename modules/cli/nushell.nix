{
  programs.nushell = {
    enable = true;

    settings = {
      show_banner = false;
    };
  };

  programs.nix-your-shell = {
    enable = true;
    enableNushellIntegration = true;
  };
}

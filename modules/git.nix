{
  programs.git = {
    enable = true;

    settings = {
      user = {
        name = "Daniel Nagel";
        email = "grizzlyschaf@gmail.com";
      };

      pull.rebase = true;
    };
  };
}

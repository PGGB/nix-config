{
  delib,
  pkgs,
  host,
  ...
}:
delib.module {
  name = "programs.tmux";

  options = delib.singleEnableOption host.cliFeatured;

  home.ifEnabled = {
    programs.tmux = {
      enable = true;
      prefix = "C-a";
      shell = "${pkgs.nushell}/bin/nu";
      sensibleOnTop = true;
      plugins = with pkgs; [
        tmuxPlugins.tmux-thumbs
      ];
    };
  };
}

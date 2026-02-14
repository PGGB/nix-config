{ pkgs, ... }:
{
  programs.tmux = {
    enable = true;
    prefix = "C-a";
    shell = "${pkgs.nushell}/bin/nu";
    sensibleOnTop = true;
    plugins = with pkgs; [
      tmuxPlugins.tmux-thumbs
    ];
  };
}

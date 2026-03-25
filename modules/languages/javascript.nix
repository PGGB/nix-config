{ pkgs, ... }:
{
  home.packages = with pkgs; [
    pnpm
    typescript
    bun
    nodejs
  ];
}

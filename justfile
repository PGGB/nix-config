switch:
  sudo nixos-rebuild switch --flake .

test:
  sudo nixos-rebuild test --flake .

boot:
  sudo nixos-rebuild boot --flake .

update:
  nix flake update --commit-lock-file

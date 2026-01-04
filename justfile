nix-rebuild := if os() == "macos" { "darwin-rebuild" } else { "nixos-rebuild" }
switch:
  sudo {{ nix-rebuild }} switch --flake .

test:
  sudo {{ nix-rebuild }} test --flake .

boot:
  sudo {{ nix-rebuild }} boot --flake .

update:
  nix flake update --commit-lock-file

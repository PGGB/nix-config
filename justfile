NIX-REBUILD := if os() == "macos" { "darwin-rebuild" } else { "nixos-rebuild" }
switch *args:
  sudo {{ NIX-REBUILD }} switch --flake . {{ args }}

test *args:
  sudo {{ NIX-REBUILD }} test --flake . {{ args }}

boot *args:
  sudo {{ NIX-REBUILD }} boot --flake . {{ args }}

# update *args:
#   #!/usr/bin/env bash
#   set -euo pipefail
#   tack update {{ args }}
#   git add -A -- .tack
#   if git diff --cached --quiet -- .tack; then
#     echo "tack: no changes to commit"
#   else
#     git commit -m "tack: Update pins" -- .tack
#   fi

hm *args:
  home-manager switch --flake . {{ args }}

set-remote:
  git remote set-url --push origin git@github.com:PGGB/nix-config.git

SSH_OPTIONS := "-o PubkeyAuthentication=no -o UserKnownHostsFile=/dev/null -o StrictHostKeyChecking=no"
vm-bootstrap0 vm_ip:
  ssh {{ SSH_OPTIONS }} root@{{ vm_ip }} " \
    parted /dev/vda -- mklabel gpt; \
    parted /dev/vda -- mkpart primary 512MB -8GB; \
    parted /dev/vda -- mkpart primary linux-swap -8GB 100\%; \
    parted /dev/vda -- mkpart ESP fat32 1MB 512MB; \
    parted /dev/vda -- set 3 esp on; \
    sleep 1; \
    mkfs.ext4 -L nixos /dev/vda1; \
    mkswap -L swap /dev/vda2; \
    mkfs.fat -F 32 -n boot /dev/vda3; \
    sleep 1; \
    mount /dev/disk/by-label/nixos /mnt; \
    mkdir -p /mnt/boot; \
    mount /dev/disk/by-label/boot /mnt/boot; \
    nixos-generate-config --root /mnt; \
    sed --in-place '/system\.stateVersion = .*/a \
      nix.package = pkgs.nixVersions.latest;\n \
      nix.extraOptions = \"experimental-features = nix-command flakes\";\n \
      services.openssh.enable = true;\n \
      services.openssh.settings.PasswordAuthentication = true;\n \
      services.openssh.settings.PermitRootLogin = \"yes\";\n \
      users.users.root.initialPassword = \"root\";\n \
    ' /mnt/etc/nixos/configuration.nix; \
    nixos-install --no-root-passwd; \
    "

vm-bootstrap vm_ip:
  ssh {{ SSH_OPTIONS }} root@{{ vm_ip }} " \
    nix-shell -p git --run \" \
    git clone https://codeberg.org/PGGB/nix-config; \
    cd nix-config; \
    nixos-rebuild boot --flake .#nixos-macvm;\" \
  "

vm-connect vm_ip:
  ssh {{ SSH_OPTIONS }} root@{{ vm_ip }}

unlock-secrets:
  #!/usr/bin/env bash
  set -euo pipefail
  if ! command -v git-crypt >/dev/null 2>&1; then
    echo "git-crypt is not in PATH; install it before unlocking secrets" >&2
    exit 1
  fi
  key_file=/tmp/nix-config-git-crypt.key
  trap 'rm -f "$key_file"' EXIT
  op document get "nix-config git-crypt key" --output "$key_file"
  git-crypt unlock "$key_file"

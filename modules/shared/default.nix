{ ... }:

{
  imports = [
    ./core.nix
    ./security/hardening.nix
    ./services/sops.nix
    ./services/tailscale.nix
    ./services/minecraft.nix
    ./services/backups.nix
  ];
}

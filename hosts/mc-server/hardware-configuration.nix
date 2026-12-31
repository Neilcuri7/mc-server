# PLACEHOLDER — Replace this file with /etc/nixos/hardware-configuration.nix
# from your target Core i3 NixOS PC before running nixos-rebuild switch.
{ lib, modulesPath, ... }:

{
  imports = [ (modulesPath + "/profiles/qemu-guest.nix") ];

  fileSystems."/" = {
    device = "/dev/disk/by-label/nixos";
    fsType = "ext4";
  };

  nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";
}

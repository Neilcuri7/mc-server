{ config, pkgs, ... }:

let
  mcImportWorld = pkgs.writeShellApplication {
    name = "mc-import-world";
    runtimeInputs = with pkgs; [ coreutils findutils gnutar zstd unzip systemd ];
    text = builtins.readFile ../../scripts/mc-import-world.sh;
  };

  mcResetWorld = pkgs.writeShellApplication {
    name = "mc-reset-world";
    runtimeInputs = with pkgs; [ coreutils systemd ];
    text = builtins.readFile ../../scripts/mc-reset-world.sh;
  };
in
{
  imports = [
    ./hardware-configuration.nix
  ];

  networking.hostName = "mc-server";

  # Required for minecraft-server (unfreeRedistributable) and hardware firmware
  nixpkgs.config.allowUnfree = true;

  # Bootloader (adjust to grub if the target Core i3 PC uses legacy BIOS instead of UEFI)
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  # Daily backups with 5-day retention (local + remote PC over Tailscale)
  mcBackup = {
    enable = true;
    retentionDays = 5;
    schedule = "04:00";
    # Uncomment once SSH backup key is configured:
    # remoteTarget = "rylai@haimiya:/mnt/storage/backups/minecraft";
  };

  environment.systemPackages = [ mcImportWorld mcResetWorld ];

  system.stateVersion = "24.11";
}

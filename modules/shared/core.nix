{ config, pkgs, ... }:

{
  # Enable nix-ld so remote IDEs / Antigravity SSH server binaries can run on NixOS
  programs.nix-ld.enable = true;

  # Headless server optimizations for Core i3 + 8 GB DDR3
  zramSwap = {
    enable = true;
    memoryPercent = 50;
  };

  nix = {
    settings = {
      experimental-features = [ "nix-command" "flakes" ];
      auto-optimise-store = true;
    };
    gc = {
      automatic = true;
      dates = "weekly";
      options = "--delete-older-than 14d";
    };
  };

  time.timeZone = "America/Lima";
  i18n.defaultLocale = "en_US.UTF-8";

  # Minimal admin user (add your SSH public key before disabling PasswordAuthentication)
  users.users.hina = {
    isNormalUser = true;
    extraGroups = [ "wheel" ];
    openssh.authorizedKeys.keys = [
      # Replace with your SSH public key:
      # "ssh-ed25519 AAAA... rylai@haimiya"
    ];
  };

  security.sudo.wheelNeedsPassword = true;

  environment.systemPackages = with pkgs; [
    git
    htop
    btop
    tmux
    rsync
    zstd
    unzip
    mcrcon
    vim
  ];
}

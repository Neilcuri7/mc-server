{ config, lib, pkgs, ... }:

let
  # Only include .jar files from ../../../mods so no stray files enter the Nix store
  serverMods = lib.cleanSourceWith {
    src = ../../../mods;
    filter = path: type:
      type == "directory" || lib.hasSuffix ".jar" path;
  };

  # Aikar's G1GC flags tuned for 3G-4G heap on Core i3 + 8 GB DDR3
  aikarFlags = lib.concatStringsSep " " [
    "-Xms3G"
    "-Xmx4G"
    "-XX:+UseG1GC"
    "-XX:+ParallelRefProcEnabled"
    "-XX:MaxGCPauseMillis=100"
    "-XX:+UnlockExperimentalVMOptions"
    "-XX:+DisableExplicitGC"
    "-XX:G1NewSizePercent=30"
    "-XX:G1MaxNewSizePercent=40"
    "-XX:G1HeapRegionSize=8M"
    "-XX:G1ReservePercent=10"
    "-XX:G1HeapWastePercent=5"
    "-XX:G1MixedGCCountTarget=4"
    "-XX:InitiatingHeapOccupancyPercent=15"
    "-XX:G1MixedGCLiveThresholdPercent=90"
    "-XX:G1RSetUpdatingPauseTimePercent=5"
    "-XX:SurvivorRatio=32"
    "-XX:+PerfDisableSharedMem"
    "-XX:MaxTenuringThreshold=1"
  ];
in
{
  services.minecraft-servers = {
    enable = true;
    eula = true;
    # Firewall is managed strictly on tailscale0 in services/tailscale.nix
    openFirewall = false;
    dataDir = "/srv/minecraft";

    servers.survival = {
      enable = true;
      autoStart = true;
      package = pkgs.fabricServers.fabric-1_20_1;
      jvmOpts = aikarFlags;

      # Declarative server-side mods and datapacks (client-only mods excluded)
      symlinks = {
        mods = serverMods;
        "world/datapacks/mc_airdrops" = ../../../datapacks/mc_airdrops;
        "world/datapacks/mc_director" = ../../../datapacks/mc_director;
      };

      serverProperties = {
        server-port = 25565;
        motd = "Zombie Apocalypse 1.20.1 Fabric - Self-Hosted NixOS";
        max-players = 10;
        difficulty = "normal";
        gamemode = "survival";
        allow-nether = false;

        # Mixed premium + non-premium players (protected by Tailscale private network)
        online-mode = false;
        enforce-secure-profile = false;
        white-list = false;
        enforce-whitelist = false;

        # Tuned for Core i3 + Zombie Apocalypse (daytime mobs & structures)
        view-distance = 7;
        simulation-distance = 4;
        network-compression-threshold = 512;
        spawn-protection = 0;

        # Local-only RCON (password should be managed via sops-nix; never commit secrets)
        enable-rcon = true;
        "rcon.port" = 25575;
      };

      # Add your friends' exact Minecraft usernames here:
      # whitelist = {
      #   YourUsername = "00000000-0000-0000-0000-000000000000";
      # };
    };
  };
}

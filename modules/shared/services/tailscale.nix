{ config, ... }:

{
  networking.networkmanager.enable = true;

  # Tailscale mesh VPN (free Node Sharing for friends)
  services.tailscale.enable = true;

  # Strict firewall: Minecraft (25565) is ONLY reachable over tailscale0
  networking.firewall = {
    enable = true;
    # Keep LAN SSH only for initial setup; remove 22 here once Tailscale is connected
    allowedTCPPorts = [ 22 ];
    allowedUDPPorts = [ config.services.tailscale.port ];

    interfaces.tailscale0 = {
      allowedTCPPorts = [
        22    # SSH administration
        25565 # Minecraft Java server
      ];
      allowedUDPPorts = [
        24454 # Simple Voice Chat proximity voice
      ];
    };
  };
}

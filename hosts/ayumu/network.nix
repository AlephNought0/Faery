{
  # Shared networking and firewall ports are in modules/types/desktop/network.nix.
  networking = {
    networkmanager.wifi.powersave = false;

    firewall = {
      allowedTCPPorts = [
        9770
        18080
      ];

      allowedUDPPorts = [
        9770
      ];
    };
  };
}

{
  # Shared networking and firewall ports are in modules/types/desktop/network.nix.
  networking = {
    networkmanager.wifi.powersave = false;

    firewall = {
      allowedTCPPorts = [
        9770
      ];

      allowedUDPPorts = [
        9770
        24454 # Simple Voice Chat audio
      ];
    };
  };
}

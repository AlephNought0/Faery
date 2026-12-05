{
  # Shared services are in modules/common (ssh) and modules/types/desktop (flatpak, jellyfin, udisks, polkit).
  services.zerotierone = {
    enable = true;
    joinNetworks = [
      "6ab565387af26e69"
      "3efa5cb78a253dd2"
    ];
  };
}

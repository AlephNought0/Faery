{
  services = {
    jellyfin = {
      enable = true;
      openFirewall = true;
    };

    # Needs xdg portals, which faery.system.xdg.enable sets up.
    flatpak.enable = true;
  };
}

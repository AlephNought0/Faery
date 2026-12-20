{pkgs, ...}: {
  # Shared services are in modules/common (ssh) and modules/types/desktop (flatpak, jellyfin, udisks, polkit).
  systemd.user.services.sunshine.environment = {
    LIBVA_DRM_DEVICE = "/dev/dri/renderD128";
  };

  services = {
    zerotierone = {
      enable = true;
      joinNetworks = [
        "e3918db4835d47eb"
        "6ab565387acc2d0b"
      ];
    };

    sunshine = {
      enable = true;
      autoStart = true;
      capSysAdmin = true;
      openFirewall = true;

      settings = {
        capture = "kms";
      };
    };

    avahi = {
      enable = true;
      nssmdns4 = true;
      openFirewall = true;
    };

    printing = {
      enable = true;
      drivers = [pkgs.brlaser];
    };

    jellyfin = {
      enable = true;
      openFirewall = true;
    };

    gnome.gnome-keyring.enable = false;

    input-remapper.enable = true;
    usbmuxd.enable = true;
  };

  security = {
    pam.services.login.enableGnomeKeyring = false;
    polkit.enablePkexecWrapper = true;
  };
}

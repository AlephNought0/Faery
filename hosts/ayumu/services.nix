{pkgs, ...}: {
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

    jellyfin = {
      enable = true;
      openFirewall = true;
    };

    sunshine = {
      enable = true;
      autoStart = true;
      capSysAdmin = true;
      openFirewall = true;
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

    gnome.gnome-keyring.enable = false;

    flatpak.enable = true;
    udisks2.enable = true;
    input-remapper.enable = true;
    usbmuxd.enable = true;

    openssh = {
      enable = true;
      settings.PermitRootLogin = "no";
    };
  };

  security = {
    pam.services.login.enableGnomeKeyring = false;
    polkit = {
      enable = true;
      enablePkexecWrapper = true;

      extraConfig = ''
        polkit.addRule(function(action, subject) {
            if ((action.id == "org.freedesktop.udisks2.filesystem-mount-system" ||
                 action.id == "org.freedesktop.udisks2.filesystem-mount") &&
            subject.isInGroup("storage")) {
                return polkit.Result.YES;
            }
        });
      '';
    };
  };

  systemd = {
    user.services = {
      plasma-polkit-agent = {
        enable = true;
        wantedBy = ["graphical-session.target"];
        wants = ["graphical-session.target"];
        after = ["graphical-session.target"];
        serviceConfig = {
          Type = "simple";
          ExecStart = "${pkgs.kdePackages.polkit-kde-agent-1}/libexec/polkit-kde-authentication-agent-1";
          Restart = "on-failure";
          RestartSec = 1;
          TimeoutStopSec = 10;
        };
      };
    };
  };
}

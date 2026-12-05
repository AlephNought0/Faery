{
  imports = [
    ./hardware-config.nix
    ./kernel.nix
    ./bootloader.nix
    ./services.nix
    ./packages.nix
  ];

  time.timeZone = "Europe/Berlin"; # Doxxed!11!!

  faery = {
    hardware.audio.pipewire.enable = true;

    system = {
      xdg = {
        enable = true;
        defaultBrowser = "zen-beta.desktop";
        defaultEditor = "nvim.desktop";
        defaultFileManager = "dolphin.desktop";
        defaultTerminal = "foot";
      };

      virtualization.qemu.enable = true;
      kdeWithoutPlasma.enable = true;
    };

    theme.qt.enable = true;

    services = {
      syncthing.enable = true;
      sshAgent.enable = true;
    };

    programs = {
      tui = {
        nvf.enable = true;
        btop.enable = true;
        nh.enable = true;
      };

      browsers = {
        zen.enable = true;
        floorp.enable = true;
      };

      wms.niri.enable = true;
      displayManagers.sddm.enable = true;

      mullvad.enable = true;
      vesktop.enable = true;
      #steam.enable = true;
      opentablet.enable = true;
      easyeffects.enable = true;
      quickshell.enable = true;
    };

    overlays.dolphin.noAlternate.enable = true;
    user.homeManager.enable = true;
  };
}

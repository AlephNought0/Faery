{
  imports = [
    ./fonts.nix
    ./hardware-config.nix
    ./kernel.nix
    ./network.nix
    ./users.nix
    ./bootloader.nix
    ./misc.nix
    ./services.nix
    ./udev.nix
    ./packages.nix
    ./eac.nix
  ];

  time.timeZone = "Europe/London"; # Doxxed!11!!

  faery = {
    hardware = {
      gpu = "amd";
      cpu = "amd";
      mesaGit.enable = true;

      audio.pipewire.enable = true;
    };

    system = {
      performance = {
        cpuScheduler.enable = true;
        ioScheduler.enable = true;
        kernelTweaks.enable = true;
      };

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

    theme = {
      qt.enable = true;
      catppuccin.enable = true;
    };

    services = {
      syncthing.enable = true;
      dunst.enable = true;
      sshAgent.enable = true;
    };

    programs = {
      tui = {
        nvf.enable = true;
        btop.enable = true;
        nh.enable = true;
      };

      browsers.zen.enable = true;
      wms.niri.enable = true;
      displayManagers.sddm.enable = true;
      mullvad.enable = true;
      steam.enable = true;
      opentablet.enable = true;
      easyeffects.enable = true;
      quickshell.enable = true;
      corectrl.enable = true;
      openrgb.enable = true;
    };

    overlays.dolphin.noAlternate.enable = true;
    user.homeManager.enable = true;
  };
}

{
  config,
  pkgs,
  lib,
  ...
}: {
  boot.loader.systemd-boot.extraInstallCommands = ''
    for f in /boot/EFI/nixos/*-bzImage.efi; do
      case "$f" in *cachyos-eac-bin*) continue ;; esac
      ${pkgs.sbctl}/bin/sbctl sign "$f"
    done
  '';

  chaotic.cachyos-eac.enable = true;

  specialisation.eac.configuration = {
    boot = {
      kernelPackages = lib.mkForce (pkgs.linuxPackages_cachyos-eac-bin.extend (_: _: {
        inherit (pkgs.linuxPackages) cpupower;
      }));
      extraModulePackages = lib.mkForce [];
      kernelModules = lib.mkForce ["ntsync"];
    };

    #powerManagement.cpuFreqGovernor = lib.mkForce null;
  };

  # Proton build for the Epic Games Launcher (pinned via EGL_PROTON_PIN in pkgs/epic-games-launcher).
  home-manager.users.${config.faery.user.name}.home.file.".local/share/com.epicgames.eglv2/compat/runtime/${pkgs.proton-ge-bin.version}".source =
    (pkgs.proton-ge-bin.overrideAttrs {
      userSettings = {
        MESA_SHADER_CACHE_MAX_SIZE = "12G";
        PROTON_USE_NTSYNC = "1";
        PROTON_ENABLE_WAYLAND = "1";
      };
    }).steamcompattool;
}

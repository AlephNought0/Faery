{
  pkgs,
  config,
  lib,
  ...
}: let
  inherit (lib) mkIf;

  cfg = config.faery.services.eac;
in {
  config = mkIf cfg.enable {
    boot.loader.systemd-boot.extraInstallCommands = ''
      for f in /boot/EFI/nixos/*-bzImage.efi; do
        case "$f" in *cachyos-eac-bin*) continue ;; esac
        ${pkgs.sbctl}/bin/sbctl sign "$f"
      done
    '';

    chaotic.cachyos-eac.enable = true;

    specialisation.eac.configuration = {
      boot = {
        kernelPackages = lib.mkForce pkgs.linuxPackages_cachyos-eac-bin;
        extraModulePackages = lib.mkForce [pkgs.linuxPackages_cachyos-eac-bin.r8125];
        kernelModules = lib.mkForce ["ntsync"];
      };

      powerManagement.cpuFreqGovernor = lib.mkForce null;
    };
  };
}

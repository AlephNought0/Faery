{
  config,
  pkgs,
  lib,
  ...
}: {
  boot.loader.limine = {
    additionalFiles = {
      "efi/eac/vmlinuz.efi" = "${pkgs.linuxPackages_cachyos-eac-bin.kernel}/bzImage";

      "EFI/systemd/systemd-bootx64.efi" = "${pkgs.linuxPackages_cachyos-eac-bin.signedBootloader}/systemd-bootx64.efi.signed";

      "loader/loader.conf" = pkgs.writeText "loader.conf" ''
        default eac.conf
        timeout 0
        editor no
      '';

      "loader/entries/eac.conf" = pkgs.writeText "eac.conf" ''
        title NixOS (EAC)
        linux /efi/eac/vmlinuz.efi
        initrd /efi/eac/initrd
        options init=/nix/var/nix/profiles/system/specialisation/eac/init nohz=off hpet=disable clocksource=tsc tsc=reliable amdgpu.runpm=0 root=fstab loglevel=4 amdgpu.ppfeaturemask=0xfffd7fff lsm=landlock,lockdown,yama,integrity,bpf lockdown=integrity module.sig_enforce=1 intel_iommu=on iommu.passthrough=0 sysctl.kernel.kexec_load_disabled=1
      '';
    };

    secureBoot.signAdditionalFiles.skip = [
      "efi/eac/vmlinuz.efi"
      "EFI/systemd/systemd-bootx64.efi"
    ];

    extraInstallCommands = ''
      ${pkgs.coreutils}/bin/mkdir -p /boot/efi/eac
      ${pkgs.coreutils}/bin/cp /nix/var/nix/profiles/system/specialisation/eac/initrd /boot/efi/eac/initrd
    '';

    extraEntries = ''
      /Fortnite (EAC)
        protocol: efi_boot_entry
        entry: Linux Boot Manager
    '';
  };

  chaotic.cachyos-eac.enable = true;

  specialisation.eac.configuration = {
    boot = {
      kernelPackages = lib.mkForce pkgs.linuxPackages_cachyos-eac-bin;
      extraModulePackages = lib.mkForce [];
      kernelModules = lib.mkForce ["ntsync"];
    };

    powerManagement.cpuFreqGovernor = "performance";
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

{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib) mkIf mkEnableOption;

  cfg = config.faery.system.virtualization.qemu;
in {
  options.faery.system.virtualization.qemu = {
    enable = mkEnableOption "qemu module.";
  };

  config = mkIf cfg.enable {
    environment.systemPackages = with pkgs; [
      qemu
      qemu_kvm
    ];

    programs.virt-manager.enable = true;

    virtualisation = {
      libvirtd = {
        enable = true;
        onBoot = "ignore";
        onShutdown = "shutdown";

        qemu = {
          package = pkgs.qemu_kvm;
          runAsRoot = false;
        };
      };
    };

    users.users.${config.faery.user.name}.extraGroups = ["libvirtd"];

    networking.firewall.trustedInterfaces = ["virbr0" "br0"];

    systemd.tmpfiles.rules = ["L+ /var/lib/qemu/firmware - - - - ${pkgs.qemu}/share/qemu/firmware"];
  };
}

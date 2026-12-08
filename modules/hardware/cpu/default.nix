{
  config,
  lib,
  ...
}: let
  inherit (lib) mkIf mkOption;
  inherit (lib.types) enum;

  cfg = config.faery.hardware.cpu;
in {
  imports = [
    ./intel.nix
    ./amd.nix
  ];

  options.faery.hardware.cpu = mkOption {
    type = enum ["amd" "intel" "none"];
    default = "none";
    description = "Installs the drivers and microcode for the cpu of the specified manufacturer";
  };

  # Shared by every vendor.
  config = mkIf (cfg != "none") {
    services.upower.enable = true;
    powerManagement.cpuFreqGovernor = "performance";
  };
}

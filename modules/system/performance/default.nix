{lib, ...}: let
  inherit (lib) mkEnableOption;
in {
  imports = [
    ./cpu-scheduler.nix
    ./io-scheduler.nix
    ./kernel.nix
  ];

  options.faery.system.performance = {
    cpuScheduler.enable = mkEnableOption "usage of cpu scheduler performance module.";
    ioScheduler.enable = mkEnableOption "usage of io scheduler performance module.";
    kernelTweaks.enable = mkEnableOption "tweaks for kernel to improve performance.";
  };
}

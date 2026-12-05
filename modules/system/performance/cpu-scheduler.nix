{
  lib,
  config,
  ...
}: let
  inherit (lib) mkIf;

  cfg = config.faery.system.performance;
in {
  config = mkIf cfg.cpuScheduler.enable {
    services.scx-loader = {
      enable = true;
      config = {
        default_sched = "scx_rusty";
        default_mode = "LowLatency";
      };
    };
  };
}

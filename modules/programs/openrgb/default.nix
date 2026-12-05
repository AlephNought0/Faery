{
  config,
  lib,
  ...
}: let
  inherit (lib) mkIf mkEnableOption;

  cfg = config.faery.programs.openrgb;
in {
  options.faery.programs.openrgb.enable = mkEnableOption "openrgb module.";

  config = mkIf cfg.enable {
    services.hardware.openrgb = {
      enable = true;
      motherboard = config.faery.hardware.cpu;
    };
  };
}

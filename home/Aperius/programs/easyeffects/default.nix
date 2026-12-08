{
  osConfig,
  lib,
  ...
}: let
  inherit (lib) mkIf;

  cfg = osConfig.faery.programs.easyeffects;
in {
  config = mkIf cfg.enable {
    services.easyeffects.enable = true;
  };
}

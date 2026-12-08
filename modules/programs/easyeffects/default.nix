{
  config,
  lib,
  ...
}: let
  inherit (lib) mkIf mkEnableOption;

  cfg = config.faery.programs.easyeffects;
in {
  options.faery.programs.easyeffects.enable = mkEnableOption "easyeffects module.";

  config = mkIf cfg.enable {
    # For now I see no reason to use dconf anywhere else so I won't make a dedicated file and option for it.
    programs.dconf.enable = true;
  };
}

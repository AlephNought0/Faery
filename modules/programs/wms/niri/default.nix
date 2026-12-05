{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib) mkIf mkEnableOption;
  cfg = config.faery.programs.wms.niri;
in {
  options.faery.programs.wms.niri.enable = mkEnableOption "niri module.";

  config = mkIf cfg.enable {
    programs.niri = {
      enable = true;
      package = pkgs.niri_git;
    };
  };
}

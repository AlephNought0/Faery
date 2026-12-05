{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib) mkIf mkEnableOption;

  cfg = config.faery.programs.opentablet;
in {
  options.faery.programs.opentablet.enable = mkEnableOption "opentablet module.";

  config = mkIf cfg.enable {
    hardware.opentabletdriver = {
      enable = true;
      daemon.enable = true;
      package = pkgs.opentabletdriver;
    };
  };
}

{
  lib,
  config,
  ...
}: let
  inherit (lib) mkIf mkEnableOption;

  cfg = config.faery.programs.mullvad;
in {
  options.faery.programs.mullvad.enable = mkEnableOption "mullvad module.";

  config = mkIf cfg.enable {
    services.mullvad-vpn = {
      enable = true;
      gui.enable = true;
    };
  };
}

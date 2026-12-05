{
  config,
  lib,
  ...
}: let
  inherit (lib) mkIf mkEnableOption;

  cfg = config.faery.programs.displayManagers.sddm;
in {
  options.faery.programs.displayManagers.sddm.enable = mkEnableOption "SDDM module.";

  config = mkIf cfg.enable {
    services.displayManager.sddm = {
      enable = true;
      autoNumlock = true;
      wayland.enable = true;
    };
  };
}

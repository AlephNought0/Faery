{
  config,
  lib,
  ...
}: let
  inherit (lib) mkIf mkEnableOption;

  cfg = config.faery.hardware.mouse.logitechWireless;
in {
  options.faery.hardware.mouse.logitechWireless = {
    enable = mkEnableOption "logitech wireless mouse functionality.";
  };

  config = mkIf cfg.enable {
    hardware.logitech.wireless = {
      enable = true;
      enableGraphical = true;
    };
  };
}

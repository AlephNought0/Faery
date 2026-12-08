{
  config,
  lib,
  ...
}: let
  inherit (lib) mkIf mkEnableOption;

  cfg = config.faery.programs.corectrl;
in {
  options.faery.programs.corectrl.enable = mkEnableOption "corectrl module.";

  config = mkIf cfg.enable {
    programs.corectrl.enable = true;
    users.users.${config.faery.user.name}.extraGroups = ["corectrl"];
  };
}

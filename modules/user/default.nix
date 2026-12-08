{lib, ...}: let
  inherit (lib) mkEnableOption mkOption;
  inherit (lib.types) listOf package str;
in {
  options.faery.user = {
    name = mkOption {
      type = str;
      default = "Aperius";
      description = "Name of the main user account.";
    };

    homeManager.enable = mkEnableOption "home-manager.";

    packages = mkOption {
      type = listOf package;
      default = [];
      description = "List of user specific packages";
    };
  };
}

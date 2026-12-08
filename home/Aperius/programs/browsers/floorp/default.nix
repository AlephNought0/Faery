{
  osConfig,
  lib,
  pkgs,
  ...
}: let
  inherit (lib) mkIf;
  cfg = osConfig.faery.programs.browsers.floorp;
in {
  programs.floorp = mkIf cfg.enable {
    enable = true;

    profiles = {
      "faery" = {
        id = 0;
        isDefault = true;

        extensions.packages = import ../extensions.nix pkgs;

        settings = import ../settings.nix;
      };
    };
  };
}

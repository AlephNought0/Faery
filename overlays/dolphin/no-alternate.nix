{
  lib,
  config,
  ...
}: let
  inherit (lib) mkEnableOption mkIf;

  cfg = config.faery.overlays.dolphin;
in {
  options.faery.overlays.dolphin.noAlternate.enable = mkEnableOption "overlay that removes alternate backgrounds from dolphin.";

  config = mkIf cfg.noAlternate.enable {
    nixpkgs.overlays = [
      (final: prev: {
        # overrideScope (instead of `//`) keeps kdePackages a proper scope.
        kdePackages = prev.kdePackages.overrideScope (kfinal: kprev: {
          dolphin = kprev.dolphin.overrideAttrs (oldAttrs: {
            patches =
              (oldAttrs.patches or [])
              ++ [
                ./no-alternate.patch
              ];
          });
        });
      })
    ];
  };
}

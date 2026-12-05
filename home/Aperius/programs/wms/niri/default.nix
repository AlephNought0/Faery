{
  config,
  pkgs,
  osConfig,
  lib,
  ...
}: let
  inherit (lib) mkIf;

  cfg = osConfig.faery.programs.wms.niri;
in {
  config = mkIf cfg.enable {
    # Portals are configured system-wide in modules/system/xdg.nix.

    # Out-of-store symlink to the file in this repo, so edits apply live (niri reloads on change)
    # without a rebuild, and stay tracked in git.
    xdg.configFile."niri/config.kdl".source =
      config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/Faery/home/Aperius/programs/wms/niri/config.kdl";

    home.packages = with pkgs; [
      rofi
      awww
      xwayland-satellite
      wl-screenrec
      wl-gammarelay-rs
      wl-clipboard
    ];
  };
}

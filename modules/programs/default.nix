{lib, ...}: let
  inherit (lib) mkEnableOption;
in {
  imports = [
    ./opentablet
    ./easyeffects
    ./steam
    ./wms
    ./tui
    ./sddm
    ./mullvad
    ./corectrl
    ./openrgb
    ./browsers
  ];

  # Implemented in home/Aperius/programs.
  options.faery.programs = {
    vesktop.enable = mkEnableOption "vesktop client.";
    quickshell.enable = mkEnableOption "quickshell module.";
  };
}

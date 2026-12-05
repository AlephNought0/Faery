{lib, ...}: let
  inherit (lib) mkEnableOption;
in {
  imports = [
    ./nvf
  ];

  options.faery.programs.tui = {
    btop.enable = mkEnableOption "btop module.";
    nh.enable = mkEnableOption "nh module.";
  };
}

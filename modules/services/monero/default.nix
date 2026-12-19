{
  config,
  pkgs,
  lib,
  ...
}: let
  inherit (lib) mkIf mkEnableOption;

  cfg = config.faery.services.monero;
in {
  options.faery.services.monero.enable = mkEnableOption "monero service";

  config = mkIf cfg.enable {
    services.monero = {
      enable = true;
      prune = true;
      dataDir = "/var/lib/monero";
      priorityNodes = ["10.0.0.103:18080"];

      extraConfig = ''
        out-peers=32
        allow-local-ip=1
      '';
    };

    home-manager.users.${config.faery.user.name}.home.packages = with pkgs; [
      monero-gui
    ];
  };
}

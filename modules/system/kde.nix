{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib) mkIf mkEnableOption;

  cfg = config.faery.system.kdeWithoutPlasma;
in {
  options.faery.system.kdeWithoutPlasma.enable = mkEnableOption "usage of KDE apps without Plasma desktop environment.";

  config = mkIf cfg.enable {
    # Plasma would normally start this itself.
    systemd.user.services.plasma-polkit-agent = {
      enable = true;

      wantedBy = ["graphical-session.target"];
      wants = ["graphical-session.target"];
      after = ["graphical-session.target"];

      serviceConfig = {
        Type = "simple";
        ExecStart = "${pkgs.kdePackages.polkit-kde-agent-1}/libexec/polkit-kde-authentication-agent-1";
        Restart = "on-failure";
        RestartSec = 1;
        TimeoutStopSec = 10;
      };
    };
  };
}

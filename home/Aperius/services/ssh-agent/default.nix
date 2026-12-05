{
  osConfig,
  lib,
  ...
}: let
  inherit (lib) mkIf;
  cfg = osConfig.faery.services.sshAgent;
in {
  config = mkIf cfg.enable {
    services.ssh-agent.enable = true;
  };
}

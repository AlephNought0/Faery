{lib, ...}: let
  inherit (lib) mkEnableOption;
in {
  imports = [
    ./monero
  ];

  options.faery.services = {
    syncthing.enable = mkEnableOption "syncthing service.";
    dunst.enable = mkEnableOption "dunst service.";
    sshAgent.enable = mkEnableOption "ssh-agent service.";
  };
}

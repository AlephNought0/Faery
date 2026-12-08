{osConfig, ...}: let
  inherit (osConfig.faery.user) name;
in {
  imports = [
    ./programs
    ./misc
    ./system
    ./theme
    ./services
  ];

  config = {
    home = {
      username = name;
      homeDirectory = osConfig.users.users.${name}.home;
      stateVersion = osConfig.system.stateVersion;
      packages = osConfig.faery.user.packages;
    };

    systemd.user.startServices = "sd-switch";
  };
}

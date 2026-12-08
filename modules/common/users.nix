{
  config,
  pkgs,
  ...
}: let
  inherit (config.faery.user) name;
in {
  programs.zsh.enable = true;

  users.users.${name} = {
    isNormalUser = true;
    shell = pkgs.zsh;
    createHome = true;
    home = "/home/${name}";

    extraGroups = [
      "wheel"
      "audio"
      "video"
    ];
  };
}

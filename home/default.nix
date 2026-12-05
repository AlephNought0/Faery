{
  self,
  inputs,
  config,
  lib,
  ...
}: let
  inherit (lib.modules) mkIf mkForce;

  cfg = config.faery.user;
  specialArgs = {inherit inputs self;};
in {
  home-manager = mkIf cfg.homeManager.enable {
    verbose = true;
    useGlobalPkgs = true;
    useUserPackages = true;
    extraSpecialArgs = specialArgs;

    users.${cfg.name} = {
      imports = [
        ./Aperius/default.nix
      ];
    };

    sharedModules = [
      inputs.zen-browser.homeModules.beta
      inputs.catppuccin.homeModules.catppuccin
      {
        nix.package = mkForce config.nix.package;
        programs.home-manager.enable = true;

        manual = {
          manpages.enable = false;
          html.enable = false;
          json.enable = false;
        };
      }
    ];
  };
}

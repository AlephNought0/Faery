{
  lib,
  inputs,
  rootDir,
}: let
  # The base every host shares: its own directory, the faery modules, and the config for its
  # `type` of machine (modules/types/<type>, e.g. "desktop" or "server").
  # Anything else a host needs (home-manager, external NixOS modules, ...) is passed in `modules`.
  mkSystem = name: {
    type,
    stateVersion,
    hostPlatform,
    modules ? [],
  }: let
    typeModules = rootDir + "/modules/types/${type}";
  in
    lib.throwIfNot (builtins.pathExists typeModules)
    "${name}: unknown machine type \"${type}\", there is no modules/types/${type}"
    lib.nixosSystem {
      specialArgs = {
        inherit lib inputs;
        inherit (inputs) self;
      };
      modules =
        [
          (rootDir + "/hosts/${lib.toLower name}")
          (rootDir + "/modules")
          typeModules
          {
            nixpkgs.hostPlatform = hostPlatform;
            system.stateVersion = stateVersion;
            networking.hostName = name;
          }
        ]
        ++ modules;
    };

  mkMacSystem = name: {
    type,
    stateVersion,
    modules ? [],
  }:
    mkSystem name {
      inherit type stateVersion;
      hostPlatform = "aarch64-linux";
      modules =
        [
          (rootDir + "/modules/mac")
          inputs.nixos-apple-silicon.nixosModules.apple-silicon-support
        ]
        ++ modules;
    };
in {
  inherit mkSystem mkMacSystem;
}

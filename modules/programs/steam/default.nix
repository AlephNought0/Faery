{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib) mkIf mkEnableOption mkOption;
  inherit (lib.types) float;

  cfg = config.faery.programs.steam;

  proton-ge-9 = pkgs.proton-ge-bin_edge.overrideAttrs (oldAttrs: rec {
    version = "GE-Proton9-2";

    src = pkgs.fetchzip {
      url = "https://github.com/GloriousEggroll/proton-ge-custom/releases/download/${version}/${version}.tar.gz";
      hash = "sha256-NqBzKonCYH+hNpVZzDhrVf+r2i6EwLG/IFBXjE2mC7s=";
    };

    preFixup = ''
      substituteInPlace "$steamcompattool/compatibilitytool.vdf" \
        --replace-fail "${version}" "${version}"
    '';
  });
in {
  options.faery.programs.steam = {
    enable = mkEnableOption "steam module.";
    scaling = mkOption {
      type = float;
      description = "Individual scaling for steam.";
      default = 1.0;
    };
  };

  config = mkIf cfg.enable {
    programs = {
      gamescope = {
        enable = true;
        package = pkgs.gamescope_git;
        #capSysNice = true;
      };

      steam = {
        enable = true;
        gamescopeSession.enable = true;
        remotePlay.openFirewall = true; # Open ports in the firewall for Steam Remote Play
        dedicatedServer.openFirewall = true; # Open ports in the firewall for Source Dedicated Server
        protontricks.enable = true;

        package = pkgs.steam.override {
          extraPkgs = pkgs:
            with pkgs; [
              libgdiplus
              libpng
              libpulseaudio
              libvorbis
              stdenv.cc.cc.lib
              libkrb5
              keyutils
            ];
          extraLibraries = pkgs:
            with pkgs; [
              libX11
              libXcursor
              libXi
              libXinerama
              libXScrnSaver
              pkgsi686Linux.libX11
            ];
        };

        extraCompatPackages = [
          pkgs.proton-ge-bin_edge
          proton-ge-9
        ];
      };
    };
  };
}

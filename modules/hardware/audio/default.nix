{
  config,
  options,
  lib,
  ...
}: let
  inherit (lib) mkIf mkMerge mkEnableOption optionalAttrs;

  cfg = config.faery.hardware.audio.pipewire;
  hasLowLatency = options ? services.pipewire.lowLatency;
in {
  options.faery.hardware.audio.pipewire = {
    enable = mkEnableOption "pipewire service.";
  };

  # Pipewire is the only correct choice nowadays so there's only 1 option.
  config = mkIf cfg.enable (mkMerge [
    {
      assertions = [
        {
          assertion = hasLowLatency;
          message = "faery.hardware.audio.pipewire needs nix-gaming's low latency module: add inputs.nix-gaming.nixosModules.pipewireLowLatency to this host's modules in hosts/default.nix.";
        }
      ];

      services.pipewire = {
        enable = true;
        alsa.enable = true;
        alsa.support32Bit = true;
        pulse.enable = true;
        wireplumber.enable = true;
      };

      security.rtkit.enable = true;

      # Borrowed from https://github.com/dklementowski/nix-flake/blob/master/modules/audio/default.nix
      security.pam.loginLimits = [
        {
          domain = "@audio";
          item = "memlock";
          type = "-";
          value = "unlimited";
        }
        {
          domain = "@audio";
          item = "rtprio";
          type = "-";
          value = "99";
        }
        {
          domain = "@audio";
          item = "nofile";
          type = "soft";
          value = "99999";
        }
        {
          domain = "@audio";
          item = "nofile";
          type = "hard";
          value = "524288";
        }
      ];
    }

    # Only touch the lowLatency option when nix-gaming's module is imported, so hosts without it still evaluate.
    (optionalAttrs hasLowLatency {
      services.pipewire.lowLatency = {
        enable = true;
        quantum = 64;
        rate = 48000;
      };
    })
  ]);
}

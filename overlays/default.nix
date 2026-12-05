{
  inputs,
  lib,
  ...
}: {
  imports = [
    ./dolphin
  ];

  # mkAfter so these win over same-named packages from chaotic-nyx's overlay.
  nixpkgs.overlays = lib.mkAfter [inputs.self.overlays.default];
}

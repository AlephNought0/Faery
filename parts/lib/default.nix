{inputs, ...}: let
  # The builders receive the *extended* lib (`final`), so modules get
  # `lib.customKernelPackages` etc. without going through `inputs.self.lib`.
  extendedLib = inputs.nixpkgs.lib.extend (final: prev:
    (import ./kernel.nix {})
    // (import ./builders.nix {
      lib = final;
      inherit inputs;
      rootDir = ../..;
    }));
in {
  perSystem = {
    _module.args.lib = extendedLib;
  };
  flake = {
    lib = extendedLib;
  };
}

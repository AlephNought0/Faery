{inputs, ...}: {
  # Custom packages live in ../pkgs. Hosts get them through this overlay
  # (wired up in ../overlays), and they can be built directly with
  # `nix build .#<name>`.
  flake.overlays.default = import ../pkgs;

  perSystem = {
    system,
    pkgs,
    lib,
    ...
  }: {
    _module.args.pkgs = import inputs.nixpkgs {
      inherit system;
      config.allowUnfree = true;
      overlays = [inputs.self.overlays.default];
    };

    packages = {
      inherit (pkgs) epic-games-launcher;
    };

    # `nix run .#update-epic-games-launcher` bumps pkgs/epic-games-launcher/manifest.json.
    # Uses the nix already on PATH for prefetching.
    apps.update-epic-games-launcher = {
      type = "app";
      meta.description = "Update the custom Epic Games Launcher to Epic's latest Linux build";
      program = lib.getExe (pkgs.writeShellApplication {
        name = "update-epic-games-launcher";
        runtimeInputs = with pkgs; [coreutils curl gnused git jq];
        text = builtins.readFile ../pkgs/epic-games-launcher/update.sh;
      });
    };

    formatter = pkgs.alejandra;
  };
}

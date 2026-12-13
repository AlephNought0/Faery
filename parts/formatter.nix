{
  # `nix fmt` formats the whole repo
  perSystem = {pkgs, ...}: {
    formatter = pkgs.alejandra;
  };
}

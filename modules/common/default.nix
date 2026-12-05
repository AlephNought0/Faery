# Configuration every host gets, whatever its type.
# Type-specific config lives in modules/types/<type>, imported by mkSystem from the host's `type`.
{
  imports = [
    ./nix.nix
    ./locale.nix
    ./users.nix
    ./services.nix
  ];
}

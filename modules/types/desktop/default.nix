# Configuration every desktop (and laptop) gets, on top of modules/common.
{
  imports = [
    ./session.nix
    ./fonts.nix
    ./network.nix
    ./services.nix
    ./storage.nix
  ];
}

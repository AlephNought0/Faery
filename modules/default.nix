# Each feature declares its faery.* options in the same file that implements it.
# Features that only have home-manager config declare their options at the
# same path here, e.g. modules/services ↔ home/Aperius/services.
{
  imports = [
    ./common
    ./hardware
    ./system
    ./programs
    ./services
    ./theme
    ./user
  ];
}

{
  # Shared font packages are in modules/types/desktop/fonts.nix.
  fonts.fontconfig = {
    antialias = true;
    subpixel.rgba = "rgb";

    hinting = {
      enable = true;
      style = "slight";
    };
  };
}

{lib, ...}: {
  boot = {
    loader = {
      systemd-boot.enable = lib.mkForce false;

      timeout = 20;

      limine = {
        enable = true;
        efiSupport = true;
        maxGenerations = 5;
        secureBoot.enable = true;

        # Yes that's where I keep my wallpapers. I just haven't finished my quickshell config yet.
        style.wallpapers = ["/home/Aperius/.config/quickshell/assets/wallpapers/day/118460063_p0.jpg"];
      };
      efi.canTouchEfiVariables = true;
    };
  };
}

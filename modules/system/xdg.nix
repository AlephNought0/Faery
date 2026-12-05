{
  lib,
  config,
  pkgs,
  ...
}: let
  inherit (lib) mkIf mkOption mkEnableOption;
  inherit (lib.types) str;

  cfg = config.faery.system.xdg;
in {
  options.faery.system.xdg = {
    enable = mkEnableOption "xdg.";

    defaultBrowser = mkOption {
      type = str;
      description = "Default browser.";
    };

    defaultEditor = mkOption {
      type = str;
      description = "Default file editor.";
    };

    defaultTerminal = mkOption {
      type = str;
      description = "Default terminal.";
    };

    defaultFileManager = mkOption {
      type = str;
      description = "Default file manager.";
    };
  };

  config = mkIf cfg.enable {
    xdg.portal = {
      enable = true;
      wlr.enable = true;
      xdgOpenUsePortal = true;

      extraPortals = with pkgs; [
        kdePackages.xdg-desktop-portal-kde
        xdg-desktop-portal-gnome
      ];

      config = {
        common = {
          default = ["kde" "gnome"];
          "org.freedesktop.impl.portal.ScreenCast" = ["gnome"];
          "org.freedesktop.impl.portal.Screenshot" = ["gnome"];
          "org.freedesktop.impl.portal.FileChooser" = ["kde"];
        };
      };
    };

    systemd.user.services.xdg-desktop-portal-gnome = {
      serviceConfig.Environment = [
        "GDK_BACKEND=wayland"
      ];
    };
  };
}

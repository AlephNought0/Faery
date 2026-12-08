{
  osConfig,
  config,
  pkgs,
  lib,
  ...
}: let
  inherit (lib) mkIf;

  cfg = osConfig.faery.system.xdg;
in {
  config = mkIf cfg.enable {
    home.packages = with pkgs; [
      xdg-utils
      shared-mime-info
    ];

    xdg = {
      enable = true;
      mime.enable = true;

      mimeApps = {
        enable = true;

        defaultApplications = {
          "text/plain" = cfg.defaultEditor;
          "application/x-zerosize" = cfg.defaultEditor;
          "application/x-shellscript" = cfg.defaultEditor;
          "text/uri-list" = cfg.defaultBrowser;
          "x-scheme-handler/http" = cfg.defaultBrowser;
          "x-scheme-handler/https" = cfg.defaultBrowser;
          "x-scheme-handler/chrome" = cfg.defaultBrowser;
          "text/html" = cfg.defaultBrowser;
          "application/x-extension-htm" = cfg.defaultBrowser;
          "application/x-extension-html" = cfg.defaultBrowser;
          "application/x-extension-shtml" = cfg.defaultBrowser;
          "application/xhtml+xml" = cfg.defaultBrowser;
          "application/x-extension-xhtml" = cfg.defaultBrowser;
          "application/x-extension-xht" = cfg.defaultBrowser;
          "application/pdf" = cfg.defaultBrowser;
          "x-scheme-handler/about" = cfg.defaultBrowser;
          "x-scheme-handler/unknown" = cfg.defaultBrowser;
          "inode/directory" = cfg.defaultFileManager;

          "x-scheme-handler/roblox-player" = "org.vinegarhq.Sober.desktop";
          "x-scheme-handler/acmanager" = "ContentManager.desktop";
          "x-scheme-handler/spotify" = "spotify.desktop";
        };
      };

      userDirs = {
        enable = true;
        createDirectories = true;
        setSessionVariables = true;

        download = "${config.home.homeDirectory}/Downloads";
        desktop = "${config.home.homeDirectory}/Desktop";
        documents = "${config.home.homeDirectory}/Documents";
        music = "${config.home.homeDirectory}/Music";
        pictures = "${config.home.homeDirectory}/Pictures";
        videos = "${config.home.homeDirectory}/Videos";
      };
    };
  };
}

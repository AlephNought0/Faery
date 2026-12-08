# about:config settings for every Firefox-based browser (firefox, floorp, zen).
{
  # No location services or telemetry.
  "geo.provider.network.url" = "";
  "geo.provider.network.logging.enabled" = false;
  "geo.provider.ms-windows-location" = false;
  "geo.provider.use_corelocation" = false;
  "geo.provider.use_gpsd" = false;
  "geo.provider.use_geoclue" = false;
  "toolkit.telemetry.unified" = false;
  "toolkit.telemetry.enabled" = false;
  "toolkit.telemetry.server" = "data:,";
  "toolkit.telemetry.archive.enabled" = false;
  "toolkit.telemetry.newProfilePing.enabled" = false;
  "toolkit.telemetry.shutdownPingSender.enabled" = false;
  "toolkit.telemetry.updatePing.enabled" = false;
  "toolkit.telemetry.bhrPing.enabled" = false;
  "toolkit.telemetry.firstShutdownPing.enabled" = false;
  "toolkit.telemetry.coverage.opt-out" = true;
  "toolkit.coverage.endpoint.base" = "";
  "browser.ping-centre.telemetry" = false;
  "browser.newtabpage.activity-stream.feeds.telemetry" = false;
  "browser.newtabpage.activity-stream.telemetry" = false;

  # Enable extensions from ./extensions.nix without having to approve each one in every browser.
  "extensions.autoDisableScopes" = 0;

  # Hardware acceleration.
  "media.ffmpeg.vaapi.enabled" = true;
  "gfx.webrender.all" = true;

  "browser.toolbars.bookmarks.visibility" = true;

  "browser.theme.content-theme" = 0;

  # Enables custom stylesheets (css)
  "toolkit.legacyUserProfileCustomizations.stylesheets" = true;

  # Enables CSD
  "browser.tabs.drawInTitlebar" = true;

  # Transparency and looks.
  "browser.tabs.allow_transparent_browser" = true;
  "zen.widget.linux.transparency" = true;
  "zen.theme.gradient.show-custom-colors" = true;
  "zen.view.grey-out-inactive-windows" = false;

  "devtools.chrome.enabled" = true;
  "devtools.debugger.remote-enabled" = true;

  # Fuck you
  "media.webspeech.synth.enabled" = false;
  "media.webspeech.enabled" = false;
  "reader.parse-on-load.enabled" = false;
}

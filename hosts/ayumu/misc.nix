{
  # Shared session variables are in modules/types/desktop/session.nix.
  environment.sessionVariables = {
    QT_QPA_PLATFORM = "wayland";
    SDL_VIDEO_DRIVER = "wayland";
  };
}

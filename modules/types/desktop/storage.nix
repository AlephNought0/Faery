{config, ...}: {
  services.udisks2.enable = true;

  # Members of the storage group can mount drives without a password prompt.
  users.groups.storage = {};
  users.users.${config.faery.user.name}.extraGroups = ["storage"];

  security.polkit = {
    enable = true;

    extraConfig = ''
      polkit.addRule(function(action, subject) {
          if ((action.id == "org.freedesktop.udisks2.filesystem-mount-system" ||
               action.id == "org.freedesktop.udisks2.filesystem-mount") &&
          subject.isInGroup("storage")) {
              return polkit.Result.YES;
          }
      });
    '';
  };
}

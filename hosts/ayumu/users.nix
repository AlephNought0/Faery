{config, ...}: {
  # The user itself is defined in modules/common/users.nix.
  users.users.${config.faery.user.name}.extraGroups = [
    "render"
    "input"
  ];
}

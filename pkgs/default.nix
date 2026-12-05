# Overlay with the custom packages in this directory.
final: prev: {
  epic-games-launcher = final.callPackage ./epic-games-launcher {};
}

# Bumps manifest.json to the newest Linux build Epic publishes.
# Run with: nix run .#update-epic-games-launcher [-- path/to/repo]
# (wrapped by writeShellApplication in parts/packages.nix, which adds the shebang and `set -euo pipefail`)

repo="${1:-$(git rev-parse --show-toplevel)}"
manifest="$repo/pkgs/epic-games-launcher/manifest.json"

# Epic's installer endpoint redirects to the latest build: .../Builds/EGLv2/<version>/Linux/...
encoded=$(
  curl -fsSI https://launcher-public-service-prod06.ol.epicgames.com/launcher/api/installer/download/EpicGamesLauncher-x86_64.AppImage |
    tr -d '\r' |
    sed -nE 's|^location: .*/Builds/EGLv2/([^/]+)/Linux/.*|\1|ip'
)

if [[ -z "$encoded" ]]; then
  echo "epic-games-launcher: couldn't read the latest version from Epic's redirect" >&2
  exit 1
fi

latest=$(printf '%s' "$encoded" | sed 's/%2B/+/g')
current=$(jq -r .version "$manifest")

if [[ "$latest" == "$current" ]]; then
  echo "epic-games-launcher: already at $current"
  exit 0
fi

echo "epic-games-launcher: $current -> $latest, prefetching..."
url="https://content-download-egs.distro.on.epicgames.com/Builds/EGLv2/$encoded/Linux/EpicGamesLauncher-x86_64.AppImage"
hash=$(nix store prefetch-file --json "$url" | jq -r .hash)

jq --arg version "$latest" --arg hash "$hash" '.version = $version | .hash = $hash' "$manifest" >"$manifest.tmp"
mv "$manifest.tmp" "$manifest"
echo "epic-games-launcher: updated to $latest"

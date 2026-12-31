#!/usr/bin/env bash
# install.sh            install or update
# install.sh --remove   take everything out again
set -euo pipefail
G="${XDG_CONFIG_HOME:-$HOME/.config}/ghostty"
S="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
L='config-file = ?live.conf'
if [ "${1:-}" = --remove ]; then
  rm -rf "$G/live" "$G/live.conf" "$G/themes/live-aurora"
  echo "Removed. The line \"$L\" in $G/config is harmless and can be deleted."
  exit 0
fi
mkdir -p "$G/live/shaders" "$G/themes"
cp "$S"/shaders/*.glsl "$G/live/shaders/"
cp "$S"/{mascot.txt,starship.toml,fastfetch.jsonc,live.zsh} "$G/live/"
cp "$S/themes/live-aurora" "$G/themes/"
cp "$S/live.conf" "$G/live.conf"
touch "$G/config"
grep -qxF "$L" "$G/config" || printf '\n%s\n' "$L" >> "$G/config"
ghostty +validate-config
echo "Installed. Reload Ghostty (ctrl+shift+,) or open a new window."
echo "For the mascot and prompt, add this to your .zshrc before \"starship init\":"
echo "  source $G/live/live.zsh"

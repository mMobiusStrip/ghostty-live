# Only inside Ghostty: neon prompt, and fastfetch with the mascot in every new tab.
# Source this BEFORE "starship init zsh".
if [[ $TERM_PROGRAM == ghostty && -o interactive ]]; then
  export STARSHIP_CONFIG=~/.config/ghostty/live/starship.toml
  [[ "$(</proc/$PPID/comm)" == ghostty* ]] && command fastfetch -c ~/.config/ghostty/live/fastfetch.jsonc
fi

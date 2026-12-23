#!/bin/zsh
# Links the configs into place. Existing files are backed up, never deleted.
set -e
repo=${0:A:h}
stamp=$(date +%Y%m%d-%H%M%S)

link() {
  mkdir -p "${2:h}"
  [[ "${2:A}" == "$1" ]] && return
  if [[ -e $2 || -L $2 ]]; then
    mv "$2" "$2.backup-$stamp"
    echo "backed up $2"
  fi
  ln -s "$1" "$2"
  echo "linked $2"
}

link "$repo/ghostty/config"         "$HOME/.config/ghostty/config"
link "$repo/starship/starship.toml" "$HOME/.config/starship.toml"

# Add one line to ~/.zshrc instead of replacing it, so company setup survives
line="source \"$repo/zsh/zshrc\""
if ! grep -qxF "$line" "$HOME/.zshrc" 2>/dev/null; then
  printf '\n%s\n' "$line" >> "$HOME/.zshrc"
  echo "added source line to ~/.zshrc"
fi

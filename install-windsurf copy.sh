#!/usr/bin/env bash

# Install VSCode/Windsurf extensions from extensions.txt
if [ -f "$HOME/dotfiles/extensions.txt" ]; then
  while read ext; do
    if [ ! -z "$ext" ]; then
      echo "Installing extension: $ext"
      windsurf --install-extension "$ext" || true
    fi
  done < "$HOME/dotfiles/extensions.txt"
fi
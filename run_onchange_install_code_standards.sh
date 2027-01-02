#!/bin/sh
# Installa le skill code-standards con l'install.sh del repo clone da chezmoi
# come external in ~/.local/share/code-standards (copie, non symlink).
# Lo script va in run_onchange con un commento di versione: il pull lo fa
# l'external (refreshPeriod in .chezmoiexternal.toml), quindi questo script
# riparte solo quando aumenti la versione qui sotto (es. aggiungendo una
# skill al repo). refreshPeriod e' 168h come slim-superpowers.
# code-standards-script-version: 1
set -eu

CODE_STANDARDS_HOME="$HOME/.local/share/code-standards" \
CODE_STANDARDS_SKIP_PULL=1 \
  sh "$HOME/.local/share/code-standards/install.sh"

#!/bin/sh
# Installa i symlink delle skill slim-superpowers con l'install.sh del repo
# clone da chezmoi come external in ~/.local/share/slim-superpowers.
# Lo script va in run_onchange con un commento di versione: il pull lo fa
# l'external (refreshPeriod in .chezmoiexternal.toml), quindi this script
# riparte solo quando aumenti la versione qui sotto (es. aggiungendo una
# skill al repo). refreshPeriod e' 168h come code-standards: cambialo qui e
# in .chezmoiexternal.toml se vuoi un pull piu' frequente.
# slim-superpowers-script-version: 1
set -eu

SLIM_SUPERPOWERS_HOME="$HOME/.local/share/slim-superpowers" \
SLIM_SUPERPOWERS_SKIP_PULL=1 \
  sh "$HOME/.local/share/slim-superpowers/install.sh" --replace

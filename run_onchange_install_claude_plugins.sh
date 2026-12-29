#!/bin/bash
# Plugin Claude Code da installare (scope user) su ogni macchina.
# Modificare questo file (es. aggiungere un plugin) riesegue lo script.
set -euo pipefail

command -v claude >/dev/null 2>&1 || { echo "claude non in PATH: plugin saltati"; exit 0; }
command -v jq >/dev/null 2>&1 || { echo "jq non in PATH: plugin saltati"; exit 0; }

# Dentro una sessione Claude Code CLAUDECODE è impostata e il CLI si rifiuta di partire.
claude_() { env -u CLAUDECODE claude "$@"; }

MARKETPLACE="plannotator"
# Main: plan review automatico all'uscita dal plan mode (mod non bloccante).
# Companion (Claude Code >= 2.1.326): apre da mod i comandi plannotator dietro guard.
PLUGINS=("plannotator@$MARKETPLACE" "plannotator-run@$MARKETPLACE")

if ! claude_ plugin marketplace list --json 2>/dev/null | jq -e --arg m "$MARKETPLACE" '.[] | select(.name == $m)' >/dev/null; then
  echo "==> Aggiunta marketplace backnotprop/plannotator"
  claude_ plugin marketplace add backnotprop/plannotator
fi

for id in "${PLUGINS[@]}"; do
  if claude_ plugin list --json 2>/dev/null | jq -e --arg id "$id" '.[] | select(.id == $id)' >/dev/null; then
    : # già installato
  else
    echo "==> Installazione $id"
    claude_ plugin install "$id" --scope user -y
  fi
done

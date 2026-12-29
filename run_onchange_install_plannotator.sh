#!/bin/bash
# Installer ufficiale di Plannotator (binario in ~/.local/bin, verifica sha256).
# Non interattivo; niente skill /plannotator-* in ~/.claude/skills (restano fuori da chezmoi:
# i comandi /plannotator-* li registra il mod del plugin), niente extras, niente
# model-invocable, e il plugin Claude Code lo gestisce run_onchange_install_claude_plugins.sh.
# Dopo il primo giro gli aggiornamenti del binario li fa `plannotator update`.
set -euo pipefail

curl -fsSL https://plannotator.ai/install.sh | bash -s -- \
  --non-interactive \
  --no-extras \
  --model-invocable none \
  --skip-skills \
  --skip-claude-plugin

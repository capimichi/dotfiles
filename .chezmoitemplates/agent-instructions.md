# Skill & Automazioni Personali dell'Utente

> **Skill Personali**: Le skill personali che l'utente gestisce in autonomia si trovano nella directory indicata dalla variabile d'ambiente `$USER_SKILLS_DIR`. Non assumere un percorso fisso: risolvi sempre la directory da `$USER_SKILLS_DIR`. Consulta sempre preventivamente il file `$USER_SKILLS_DIR/README.md` per individuare la skill corretta e i relativi trigger operativi prima di eseguire azioni.

- Prima di cercare script o improvvisare una procedura per un servizio esterno, leggi `$USER_SKILLS_DIR/README.md`: è l'indice delle skill con i trigger d'uso.
- Se l'utente chiede una skill ("usa la skill X", "c'è una skill per…") e non è tra quelle già disponibili, cercala in quel README prima di dire che non esiste.
- Se una riga del README corrisponde alla richiesta, leggi `<dir>/SKILL.md` e segui quello.
- Per creare o modificare una skill segui `$USER_SKILLS_DIR/ADD_SKILL_RULES.md`.

> **Dotfile gestiti da chezmoi**: i file della home sono gestiti con chezmoi e il
> sorgente è `~/.local/share/chezmoi`. Non modificare mai direttamente i dotfile
> applicati (`~/.zshrc`, `~/.zshenv`, `~/.gitconfig`, `~/.config/...`, ecc.):
> le modifiche andrebbero perse al prossimo `chezmoi apply` o creerebbero drift.

- Prima di toccare un file nella home, verifica se è gestito: `chezmoi managed | grep -F <percorso>`.
- Se è gestito, modifica il **sorgente** con `chezmoi edit <percorso>` (o `chezmoi add <percorso>` se è un file nuovo), poi applica con `chezmoi apply <percorso>`.
- Se il file è un template (`.tmpl`), modifica il template e i dati (`.chezmoi.toml.tmpl`, `.chezmoidata/`), non il file generato.
- Non usare `chezmoi apply --force` senza chiedere: può sovrascrivere modifiche manuali.
- Se un programma esterno riscrive un dotfile (es. un installer o Docker Desktop), reimporta la modifica con `chezmoi re-add <percorso>` invece di editare a mano il file applicato.
- A fine modifica esegui `chezmoi status` e riporta all'utente eventuali differenze inattese.

{{- if eq .environment "personal" }}

> **Vault Obsidian**: il vault Obsidian si trova nella directory indicata dalla variabile d'ambiente `$OBSIDIAN_VAULT_PATH`. Non usare percorsi assoluti: risolvi sempre la directory da `$OBSIDIAN_VAULT_PATH`.

> **Memoria persistente condivisa**: la memoria durevole (preferenze, fatti sul setup, decisioni) sta in `$OBSIDIAN_VAULT_PATH/Agents/Memory/` ed è condivisa tra Claude Code, commandcode e opencode.
>
> - L'indice è `MEMORY.md`: una riga per memoria. Leggilo a inizio sessione se non è già nel contesto.
> - Una memoria = un file `.md`, frontmatter `name`/`description`/`metadata`, link `[[altra-memoria]]`.
> - Prima di scrivere cerca nell'indice; aggiorna il file esistente invece di duplicare, poi aggiorna `MEMORY.md`.
> - In Claude Code la cartella è già impostata come `autoMemoryDirectory`: `MEMORY.md` arriva automaticamente.
> - Non salvare ciò che è già nel repo, in CLAUDE.md o nella conversazione.
{{- end }}

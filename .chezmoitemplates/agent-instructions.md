# Skill & Automazioni Personali dell'Utente

> **Skill Personali**: Le skill personali che l'utente gestisce in autonomia si trovano nella directory indicata dalla variabile d'ambiente `$USER_SKILLS_DIR`. Non assumere un percorso fisso: risolvi sempre la directory da `$USER_SKILLS_DIR`. Consulta sempre preventivamente il file `$USER_SKILLS_DIR/README.md` per individuare la skill corretta e i relativi trigger operativi prima di eseguire azioni.

- Prima di cercare script o improvvisare una procedura per un servizio esterno, leggi `$USER_SKILLS_DIR/README.md`: è l'indice delle skill con i trigger d'uso.
- Se l'utente chiede una skill ("usa la skill X", "c'è una skill per…") e non è tra quelle già disponibili, cercala in quel README prima di dire che non esiste.
- Se una riga del README corrisponde alla richiesta, leggi `<dir>/SKILL.md` e segui quello.
- Per creare o modificare una skill segui `$USER_SKILLS_DIR/ADD_SKILL_RULES.md`.

{{- if eq .environment "personal" }}

> **Vault Obsidian**: il vault Obsidian si trova nella directory indicata dalla variabile d'ambiente `$OBSIDIAN_VAULT_PATH`. Non usare percorsi assoluti: risolvi sempre la directory da `$OBSIDIAN_VAULT_PATH`.
{{- end }}

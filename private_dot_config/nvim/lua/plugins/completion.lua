-- Completamento solo su richiesta: il menu di blink.cmp non si apre da solo
-- e niente testo fantasma; lo si apre con <C-Space>.
return {
  {
    "saghen/blink.cmp",
    opts = {
      completion = {
        menu = { auto_show = false },
        ghost_text = { enabled = false },
      },
    },
  },
}

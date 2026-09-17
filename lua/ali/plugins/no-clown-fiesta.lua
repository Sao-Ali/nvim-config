return {
  "aktersnurra/no-clown-fiesta.nvim",
  priority = 1000,
  lazy = false,
  config = function()
    local no_clown_fiesta = require("no-clown-fiesta")

    local opts = {
      theme = "dark",
      transparent = false,
      styles = {
        type = { bold = true },
        lsp = { underline = false },
        match_paren = { underline = true },
      },
    }

    no_clown_fiesta.setup(opts)
    no_clown_fiesta.load(opts)
  end,
}

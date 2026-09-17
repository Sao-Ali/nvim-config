return {
  "stevearc/conform.nvim",
  event = { "BufReadPre", "BufNewFile" },
  config = function()
    local conform = require("conform")

    local function command_works(cmd, args)
      if vim.fn.executable(cmd) ~= 1 then
        return false
      end

      local command = { cmd }
      vim.list_extend(command, args or {})

      local ok = pcall(vim.fn.system, command)
      return ok and vim.v.shell_error == 0
    end

    local python_formatters = {}
    if command_works("isort", { "--version" }) then
      table.insert(python_formatters, "isort")
    end
    if command_works("black", { "--version" }) then
      table.insert(python_formatters, "black")
    end

    local format_on_save = {
      lsp_fallback = true,
      async = false,
      timeout_ms = 1000,
    }

    conform.setup({
      formatters_by_ft = {
        javascript = { "prettier" },
        typescript = { "prettier" },
        javascriptreact = { "prettier" },
        typescriptreact = { "prettier" },
        svelte = { "prettier" },
        css = { "prettier" },
        html = { "prettier" },
        json = { "prettier" },
        yaml = { "prettier" },
        markdown = { "prettier" },
        graphql = { "prettier" },
        liquid = { "prettier" },
        lua = { "stylua" },
        python = python_formatters,
        c = { "clang_format" },
        cpp = { "clang_format" },
      },
      format_on_save = function(bufnr)
        if vim.bo[bufnr].filetype == "python" and #python_formatters == 0 then
          return nil
        end

        return format_on_save
      end,
    })

    vim.keymap.set({ "n", "v" }, "<leader>mp", function()
      conform.format({
        lsp_fallback = true,
        async = false,
        timeout_ms = 1000,
      })
    end, { desc = "Format file or range (in visual mode)" })
  end,
}

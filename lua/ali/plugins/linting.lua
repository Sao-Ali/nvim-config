return {
	"mfussenegger/nvim-lint",
	event = { "BufReadPre", "BufNewFile" },
	config = function()
		local lint = require("lint")

		local function command_works(cmd, args)
			if vim.fn.executable(cmd) ~= 1 then
				return false
			end

			local command = { cmd }
			vim.list_extend(command, args or {})

			local ok = pcall(vim.fn.system, command)
			return ok and vim.v.shell_error == 0
		end

		local python_linters = {}
		if command_works("pylint", { "--version" }) then
			python_linters = { "pylint" }
		end

		lint.linters_by_ft = {
			javascript = { "eslint_d" },
			typescript = { "eslint_d" },
			javascriptreact = { "eslint_d" },
			typescriptreact = { "eslint_d" },
			svelte = { "eslint_d" },
			python = python_linters,
		}

		local lint_augroup = vim.api.nvim_create_augroup("lint", { clear = true })

		vim.api.nvim_create_autocmd({ "BufEnter", "BufWritePost", "InsertLeave" }, {
			group = lint_augroup,
			callback = function()
				lint.try_lint()
			end,
		})

		vim.keymap.set("n", "<leader>l", function()
			lint.try_lint()
		end, { desc = "Trigger linting for current file" })
	end,
}

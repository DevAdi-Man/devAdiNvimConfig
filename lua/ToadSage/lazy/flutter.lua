return {
	{
		"akinsho/flutter-tools.nvim",
		dependencies = {
			"nvim-lua/plenary.nvim",
			"stevearc/dressing.nvim",
		},
		config = function()
			require("flutter-tools").setup({
				lsp = {
					color = {
						enabled = true,
						background = false,
						foreground = false,
						virtual_text = true,
						virtual_text_str = "■",
					},
					settings = {
						showTodos = true,
						completeFunctionCalls = true,
						renameFilesWithClasses = "prompt",
						enableSnippets = true,
					},
				},
				debugger = {
					enabled = true,
					run_via_dap = true,
				},
				widget_guides = {
					enabled = true,
				},
			})

			-- Keybindings
			vim.keymap.set("n", "<leader>fr", "<cmd>FlutterRun<cr>", { desc = "Flutter Run" })
			vim.keymap.set("n", "<leader>fq", "<cmd>FlutterQuit<cr>", { desc = "Flutter Quit" })
			vim.keymap.set("n", "<leader>fd", "<cmd>FlutterDevices<cr>", { desc = "Flutter Devices" })
			vim.keymap.set("n", "<leader>fe", "<cmd>FlutterEmulators<cr>", { desc = "Flutter Emulators" })
			vim.keymap.set("n", "<leader>fR", "<cmd>FlutterReload<cr>", { desc = "Flutter Reload" })
			vim.keymap.set("n", "<leader>fS", "<cmd>FlutterRestart<cr>", { desc = "Flutter Restart" })
			vim.keymap.set("n", "<leader>fo", "<cmd>FlutterOutlineToggle<cr>", { desc = "Flutter Outline" })
		end,
	},
	{
		"Nash0x7E2/awesome-flutter-snippets",
		ft = { "dart" },
	},
}


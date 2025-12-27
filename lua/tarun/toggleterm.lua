return {
	"akinsho/toggleterm.nvim",
	version = "*",
	event = "VeryLazy",
	config = function()
		local toggleterm = require("toggleterm")

		toggleterm.setup({
			size = 20, -- Default terminal height
			open_mapping = [[<C-\>]], -- Toggle terminal with Ctrl + \
			hide_numbers = true, -- Hide line numbers
			shade_terminals = true,
			start_in_insert = true,
			direction = "float", -- Options: "horizontal", "vertical", "float", "tab"
			close_on_exit = true, -- Auto-close when process exits
			shell = vim.o.shell, -- Use system shell
		})

		local Terminal = require("toggleterm.terminal").Terminal
		local terminals = {}

		local function toggle_float_term(id)
			if not terminals[id] then
				terminals[id] = Terminal:new({ direction = "float", count = id })
			end
			terminals[id]:toggle()
		end

		for i = 1, 4 do
			vim.keymap.set("n", string.format("<leader>t%d", i), function()
				toggle_float_term(i)
			end, { desc = string.format("Toggle floating terminal %d", i) })
		end

		vim.keymap.set("n", "<leader>ta", function()
			toggleterm.toggle_all()
		end, { desc = "Toggle all terminals" })
	end,
}

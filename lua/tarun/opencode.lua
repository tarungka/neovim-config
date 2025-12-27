return {
	"NickvanDyke/opencode.nvim",
	dependencies = {
		"folke/snacks.nvim",
	},
	config = function()
		---@type opencode.Opts
		vim.g.opencode_opts = {
			-- Default provider will be detected (terminal/snacks)
		}

		-- Keymaps using leader prefix to avoid breaking default Vim increments
		local map = vim.keymap.set
		map({ "n", "x" }, "<leader>oa", function()
			require("opencode").ask("@this: ", { submit = true })
		end, { desc = "Opencode: Ask" })

		map({ "n", "x" }, "<leader>os", function()
			require("opencode").select()
		end, { desc = "Opencode: Select Action" })

		map({ "n", "t" }, "<leader>ot", function()
			require("opencode").toggle()
		end, { desc = "Opencode: Toggle Terminal" })

		-- Operator mappings for range support
		map({ "n", "x" }, "go", function()
			return require("opencode").operator("@this ")
		end, { expr = true, desc = "Opencode: Operator" })

		map("n", "goo", function()
			return require("opencode").operator("@this ") .. "_"
		end, { expr = true, desc = "Opencode: Line Operator" })

		-- Navigation inside session
		map("n", "<S-C-u>", function()
			require("opencode").command("session.half.page.up")
		end, { desc = "Opencode: Half page up" })

		map("n", "<S-C-d>", function()
			require("opencode").command("session.half.page.down")
		end, { desc = "Opencode: Half page down" })
	end,
}

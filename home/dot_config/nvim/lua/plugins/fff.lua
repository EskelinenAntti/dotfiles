vim.api.nvim_create_autocmd("PackChanged", {
	callback = function(ev)
		local name, kind = ev.data.spec.name, ev.data.kind
		if name == "fff" and (kind == "install" or kind == "update") then
			if not ev.data.active then
				vim.cmd.packadd("fff")
			end
			require("fff.download").download_or_build_binary()
		end
	end,
})

vim.pack.add({ "https://github.com/dmtrKovalenko/fff" })

local fff = require("fff")

vim.keymap.set("n", "<leader>f", fff.find_files, { desc = "Find files" })
vim.keymap.set("n", "<leader>/", fff.live_grep, { desc = "Grep" })
vim.keymap.set({ "n", "x" }, "<leader>*", fff.live_grep_under_cursor, { desc = "Grep word or selection" })

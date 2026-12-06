local function build(path)
	vim.notify("fff: building from source, this takes a while")
	local result = vim.system({ "cargo", "build", "--release", "-p", "fff-nvim" }, { cwd = path }):wait()
	assert(result.code == 0, "fff: build failed: " .. result.stderr)
end

vim.api.nvim_create_autocmd("PackChanged", {
	callback = function(ev)
		if ev.data.spec.name == "fff" and ev.data.kind == "update" then
			build(ev.data.path)
		end
	end,
})

vim.pack.add({ { src = "https://github.com/dmtrKovalenko/fff", version = "v0.11.0" } })

if not vim.uv.fs_stat(require("fff.download").get_binary_path()) then
	build(vim.pack.get({ "fff" }, { info = false })[1].path)
end

local fff = require("fff")

vim.keymap.set("n", "<leader>f", fff.find_files, { desc = "Find files" })
vim.keymap.set("n", "<leader>/", fff.live_grep, { desc = "Grep" })
vim.keymap.set({ "n", "x" }, "<leader>*", fff.live_grep_under_cursor, { desc = "Grep word or selection" })

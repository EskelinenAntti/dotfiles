local version = "v0.11.0"
local sha256 = {
	["x86_64-unknown-linux-gnu.so"] = "63739c275a2efa8d433e066df4de18694bbe1374670a659f38b9aa8474f59b08",
	["aarch64-apple-darwin.dylib"] = "cd198f5e2a9dde9b5a5632eabf6ac275d3b880e5b064b1bcceb0882d087e8cbc",
}

local function lib_path(path)
	return path .. "/target/release/libfff_nvim." .. require("fff.utils.system").get_lib_extension()
end

local function install(path)
	local system = require("fff.utils.system")
	local asset = system.get_triple() .. "." .. system.get_lib_extension()
	local dest = lib_path(path)
	local tmp = dest .. ".tmp"
	local url = ("https://github.com/dmtrKovalenko/fff/releases/download/%s/%s"):format(version, asset)

	vim.fn.mkdir(vim.fs.dirname(dest), "p")
	local result = vim.system({ "curl", "-fsSL", "-o", tmp, url }):wait()
	assert(result.code == 0, "fff: download failed: " .. result.stderr)

	local f = assert(io.open(tmp, "rb"))
	local actual = vim.fn.sha256(f:read("*a"))
	f:close()
	if actual ~= sha256[asset] then
		os.remove(tmp)
		error(("fff: sha256 mismatch for %s: got %s"):format(asset, actual))
	end
	assert(os.rename(tmp, dest))
end

vim.api.nvim_create_autocmd("PackChanged", {
	callback = function(ev)
		if ev.data.spec.name == "fff" and ev.data.kind == "update" then
			install(ev.data.path)
		end
	end,
})

vim.pack.add({ { src = "https://github.com/dmtrKovalenko/fff", version = version } })

local path = vim.pack.get({ "fff" })[1].path
if not vim.uv.fs_stat(lib_path(path)) then
	install(path)
end

local fff = require("fff")

vim.keymap.set("n", "<leader>f", fff.find_files, { desc = "Find files" })
vim.keymap.set("n", "<leader>/", fff.live_grep, { desc = "Grep" })
vim.keymap.set({ "n", "x" }, "<leader>*", fff.live_grep_under_cursor, { desc = "Grep word or selection" })

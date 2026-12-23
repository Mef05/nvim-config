-- Build & run the current file in a floating terminal, picked by filetype
local M = {}

local e = vim.fn.shellescape

-- per-file build output dir, so binaries never land in the repo
local function out_dir(file)
	return vim.fn.stdpath("cache") .. "/run/" .. file:gsub("/", "_")
end

local function java(file, args)
	local class = vim.fn.fnamemodify(file, ":t:r")
	local pkg
	for _, line in ipairs(vim.api.nvim_buf_get_lines(0, 0, 50, false)) do
		pkg = line:match("^%s*package%s+([%w_.]+)%s*;")
		if pkg then
			break
		end
	end

	-- source root = file's dir minus one level per package component
	local src_root = vim.fs.dirname(file)
	if pkg then
		for _ in pkg:gmatch("[^.]+") do
			src_root = vim.fs.dirname(src_root)
		end
		class = pkg .. "." .. class
	end

	local out = out_dir(src_root)
	vim.fn.delete(out, "rf") -- drop stale classes
	local root = vim.fs.root(file, {
		{ "mvnw", "gradlew", "pom.xml", "build.gradle", "build.gradle.kts" },
		"src",
		".git",
	})
	-- -sourcepath compiles only what this file references
	return string.format(
		"javac -d %s -sourcepath %s %s && java -cp %s %s%s",
		e(out),
		e(src_root),
		e(file),
		e(out),
		class,
		args()
	),
		root
end

local function c_family(cc, mpicc)
	return function(file, args)
		local dir = out_dir(file)
		vim.fn.mkdir(dir, "p")
		local exe = dir .. "/" .. vim.fn.fnamemodify(file, ":t:r")
		local src = table.concat(vim.api.nvim_buf_get_lines(0, 0, -1, false), "\n")
		if src:find("#include%s*[<\"]mpi%.h[>\"]") then
			local np = vim.fn.input("MPI processes: ", "4")
			if np == "" then
				return
			end
			return string.format(
				"%s -Wall -g %s -o %s -lm && mpirun --oversubscribe -np %s %s%s",
				mpicc,
				e(file),
				e(exe),
				np,
				e(exe),
				args()
			)
		end
		return string.format("%s -Wall -g %s -o %s -lpthread -lm && %s%s", cc, e(file), e(exe), e(exe), args())
	end
end

local runners = {
	java = java,
	c = c_family("gcc", "mpicc"),
	cpp = c_family("g++ -std=c++20", "mpicxx -std=c++20"),
	rust = function(file, args)
		local root = vim.fs.root(file, "Cargo.toml")
		if root then
			return "cargo run --" .. args(), root
		end
		local dir = out_dir(file)
		vim.fn.mkdir(dir, "p")
		local exe = dir .. "/main"
		return string.format("rustc %s -o %s && %s%s", e(file), e(exe), e(exe), args())
	end,
	go = function(file, args)
		local root = vim.fs.root(file, "go.mod")
		if root then
			return "go run ." .. args(), root
		end
		return "go run " .. e(file) .. args()
	end,
	haskell = function(file, args)
		local root = vim.fs.root(file, function(name)
			return name == "cabal.project" or name:match("%.cabal$") ~= nil
		end)
		if root then
			return "cabal run -v0 --" .. args(), root
		end
		return "runghc " .. e(file) .. args()
	end,
	python = function(file, args)
		return "python3 " .. e(file) .. args()
	end,
	javascript = function(file, args)
		return "node " .. e(file) .. args()
	end,
	typescript = function(file, args)
		return "bun " .. e(file) .. args()
	end,
	lua = function(file, args)
		return "nvim -l " .. e(file) .. args()
	end,
	sh = function(file, args)
		return "bash " .. e(file) .. args()
	end,
	zsh = function(file, args)
		return "zsh " .. e(file) .. args()
	end,
}

function M.run(ask_args)
	local ft = vim.bo.filetype
	-- markdown isn't run: <leader>r toggles in-buffer rendering instead
	if ft == "markdown" then
		require("render-markdown").toggle()
		return
	end
	local runner = runners[ft]
	local file = vim.api.nvim_buf_get_name(0)
	if not runner or file == "" then
		vim.notify("No runner for filetype '" .. ft .. "'", vim.log.levels.WARN)
		return
	end
	vim.cmd("silent! update")

	local args = function()
		return ask_args and (" " .. vim.fn.input("Args: ")) or ""
	end
	local cmd, cwd = runner(file, args)
	if not cmd then
		return
	end
	require("ui.terminal").run(cmd, { cwd = cwd or vim.fs.dirname(file), title = vim.fs.basename(file) })
end

vim.keymap.set("n", "<leader>r", function()
	M.run(false)
end, { desc = "Build & run file" })
vim.keymap.set("n", "<leader>R", function()
	M.run(true)
end, { desc = "Build & run file with args" })

return M

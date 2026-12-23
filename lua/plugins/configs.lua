local setup_treesitter = function()
        local treesitter = require("nvim-treesitter")
        treesitter.setup({})
        local ensure_installed = {
                "vim",
                "vimdoc",
                "rust",
                "haskell",
                "c",
                "cpp",
                "go",
                "html",
                "css",
                "javascript",
                "json",
                "lua",
                "markdown",
                "markdown_inline",
                "python",
                "typescript",
                "vue",
                "svelte",
                "bash",
                "java",
        }

        local config = require("nvim-treesitter.config")

        local already_installed = config.get_installed()
        local parsers_to_install = {}

        for _, parser in ipairs(ensure_installed) do
                if not vim.tbl_contains(already_installed, parser) then
                        table.insert(parsers_to_install, parser)
                end
        end

        if #parsers_to_install > 0 then
                treesitter.install(parsers_to_install)
        end

        local group = vim.api.nvim_create_augroup("TreeSitterConfig", { clear = true })
        vim.api.nvim_create_autocmd("FileType", {
                group = group,
                callback = function(args)
                        if vim.list_contains(treesitter.get_installed(), vim.treesitter.language.get_lang(args.match)) then
                                vim.treesitter.start(args.buf)
                        end
                end,
        })
end

setup_treesitter()

require("nvim-tree").setup({
        view = {
                width = 35,
        },
        filters = {
                dotfiles = false,
        },
        renderer = {
                group_empty = true,
        },
})
vim.keymap.set("n", "<leader>e", function()
        require("nvim-tree.api").tree.toggle()
end, { desc = "Toggle NvimTree" })

vim.api.nvim_set_hl(0, "NvimTreeNormalNC", { bg = "none" })
vim.api.nvim_set_hl(0, "SignColumn", { bg = "none" })
vim.api.nvim_set_hl(0, "NvimTreeSignColumn", { bg = "none" })
vim.api.nvim_set_hl(0, "NvimTreeNormal", { bg = "none" })
vim.api.nvim_set_hl(0, "NvimTreeWinSeparator", { fg = "#2a2a2a", bg = "none" })
vim.api.nvim_set_hl(0, "NvimTreeEndOfBuffer", { bg = "none" })

require("fzf-lua").setup({})

vim.keymap.set("n", "<leader>ff", function()
        require("fzf-lua").files()
end, { desc = "FZF Files" })
vim.keymap.set("n", "<leader>fg", function()
        require("fzf-lua").live_grep()
end, { desc = "FZF Live Grep" })
vim.keymap.set("n", "<leader>fb", function()
        require("fzf-lua").buffers()
end, { desc = "FZF Buffers" })
vim.keymap.set("n", "<leader>fh", function()
        require("fzf-lua").help_tags()
end, { desc = "FZF Help Tags" })
vim.keymap.set("n", "<leader>fx", function()
        require("fzf-lua").diagnostics_document()
end, { desc = "FZF Diagnostics Document" })
vim.keymap.set("n", "<leader>fX", function()
        require("fzf-lua").diagnostics_workspace()
end, { desc = "FZF Diagnostics Workspace" })

require("mini.ai").setup({})
require("mini.comment").setup({})
require("mini.move").setup({})
require("mini.surround").setup({})
require("mini.cursorword").setup({})
require("mini.indentscope").setup({})
require("mini.pairs").setup({})
require("mini.trailspace").setup({})
require("mini.bufremove").setup({})
require("mini.notify").setup({})
require("mini.icons").setup({})

require("gitsigns").setup({
        signs = {
                add = { text = "▐" },
                change = { text = "▐" },
                delete = { text = "▐" },
                topdelete = { text = "◖" },
                changedelete = { text = "●" },
                untracked = { text = "○" },
        },
        signcolumn = true,
        current_line_blame = false,
})

require("mason").setup({})
require("mason-lspconfig").setup({
        ensure_installed = { "rust_analyzer", "clangd", "hls" },
        -- jdtls is started by nvim-jdtls, not lspconfig
        automatic_enable = { exclude = { "jdtls" } },
})
require("mason-tool-installer").setup({
        ensure_installed = {
                "clang-format",
                "codelldb",
                "fourmolu",
                "hlint",
                "jdtls",
                "java-debug-adapter",
                "java-test",
        },
})
require("mason-nvim-dap").setup({
        ensure_installed = { "codelldb" },
})

vim.keymap.set("n", "]h", function()
        require("gitsigns").next_hunk()
end, { desc = "Next git hunk" })
vim.keymap.set("n", "[h", function()
        require("gitsigns").prev_hunk()
end, { desc = "Previous git hunk" })
vim.keymap.set("n", "<leader>hs", function()
        require("gitsigns").stage_hunk()
end, { desc = "Stage hunk" })
vim.keymap.set("n", "<leader>hr", function()
        require("gitsigns").reset_hunk()
end, { desc = "Reset hunk" })
vim.keymap.set("n", "<leader>hp", function()
        require("gitsigns").preview_hunk()
end, { desc = "Preview hunk" })
vim.keymap.set("n", "<leader>hb", function()
        require("gitsigns").blame_line({ full = true })
end, { desc = "Blame line" })
vim.keymap.set("n", "<leader>hB", function()
        require("gitsigns").toggle_current_line_blame()
end, { desc = "Toggle inline blame" })
vim.keymap.set("n", "<leader>hd", function()
        require("gitsigns").diffthis()
end, { desc = "Diff this" })

-- ============================================================================
-- Debugger
-- ============================================================================
vim.keymap.set("n", "<F5>", function()
        require("dap").continue()
end, { desc = "Debug: Continue" })
vim.keymap.set("n", "<F10>", function()
        require("dap").step_over()
end, { desc = "Debug: Step Over" })
vim.keymap.set("n", "<F11>", function()
        require("dap").step_into()
end, { desc = "Debug: Step Into" })
vim.keymap.set("n", "<F12>", function()
        require("dap").step_out()
end, { desc = "Debug: Step Out" })
vim.keymap.set("n", "<leader>b", function()
        require("dap").toggle_breakpoint()
end, { desc = "Debug: Toggle Breakpoint" })
vim.keymap.set("n", "<leader>B", function()
        require("dap").set_breakpoint()
end, { desc = "Debug: Set Breakpoint" })

local dap = require("dap")
dap.adapters.codelldb = {
        type = "server",
        port = "${port}",
        executable = {
                command = vim.fn.stdpath("data") .. "/mason/bin/codelldb",
                args = { "--port", "${port}" },
        },
}

dap.configurations.cpp = {
        {
                name = "Launch file",
                type = "codelldb",
                request = "launch",
                program = function()
                        return vim.fn.input("Path to executable: ", vim.fn.getcwd() .. "/", "file")
                end,
                cwd = "${workspaceFolder}",
                stopOnEntry = false,
        },
}

dap.configurations.c = dap.configurations.cpp

-- ============================================================================
-- LSP, Linting, Formatting & Completion
-- ============================================================================
local diagnostic_signs = {
        Error = " ",
        Warn = " ",
        Hint = "",
        Info = "",
}

vim.diagnostic.config({
        virtual_text = { prefix = "●", spacing = 4 },
        signs = {
                text = {
                        [vim.diagnostic.severity.ERROR] = diagnostic_signs.Error,
                        [vim.diagnostic.severity.WARN] = diagnostic_signs.Warn,
                        [vim.diagnostic.severity.INFO] = diagnostic_signs.Info,
                        [vim.diagnostic.severity.HINT] = diagnostic_signs.Hint,
                },
        },
        underline = true,
        update_in_insert = false,
        severity_sort = true,
        float = {
                border = "rounded",
                source = "always",
                header = "",
                prefix = "",
                focusable = false,
                style = "minimal",
        },
})

do
        local orig = vim.lsp.util.open_floating_preview
        function vim.lsp.util.open_floating_preview(contents, syntax, opts, ...)
                opts = opts or {}
                opts.border = opts.border or "rounded"
                return orig(contents, syntax, opts, ...)
        end
end

-- <leader>gd: go to wherever the symbol under the cursor is defined.
-- Asks the LSP for the definition first, then falls back to the declaration,
-- type definition and implementation, so it still lands somewhere for C/C++
-- headers, interfaces and library code. One result jumps straight there;
-- several open an fzf picker. Without an LSP it uses Vim's built-in gd.
local goto_methods = {
        "textDocument/definition",
        "textDocument/declaration",
        "textDocument/typeDefinition",
        "textDocument/implementation",
}

local function goto_definition()
        local bufnr = vim.api.nvim_get_current_buf()
        local win = vim.api.nvim_get_current_win()

        if #vim.lsp.get_clients({ bufnr = bufnr }) == 0 then
                vim.cmd("normal! gd")
                return
        end

        local function try(i)
                local method = goto_methods[i]
                if not method then
                        vim.notify("No definition found for '" .. vim.fn.expand("<cword>") .. "'", vim.log.levels.WARN)
                        return
                end
                if #vim.lsp.get_clients({ bufnr = bufnr, method = method }) == 0 then
                        return try(i + 1)
                end
                local params = function(client)
                        return vim.lsp.util.make_position_params(win, client.offset_encoding)
                end
                vim.lsp.buf_request_all(bufnr, method, params, function(results)
                        local items = {}
                        for client_id, res in pairs(results) do
                                local client = vim.lsp.get_client_by_id(client_id)
                                local result = res.result
                                if client and result and not vim.tbl_isempty(result) then
                                        local locations = vim.islist(result) and result or { result }
                                        vim.list_extend(
                                                items,
                                                vim.lsp.util.locations_to_items(locations, client.offset_encoding)
                                        )
                                end
                        end
                        if #items == 0 then
                                return try(i + 1)
                        end
                        if not vim.api.nvim_win_is_valid(win) then
                                return
                        end
                        if #items == 1 then
                                local item = items[1]
                                vim.api.nvim_set_current_win(win)
                                vim.cmd("normal! m'") -- so <C-o> brings you back
                                vim.cmd.edit(vim.fn.fnameescape(item.filename))
                                vim.api.nvim_win_set_cursor(0, { item.lnum, math.max(item.col - 1, 0) })
                                vim.cmd("normal! zz")
                        else
                                vim.fn.setqflist({}, " ", { title = "Definitions", items = items })
                                require("fzf-lua").quickfix()
                        end
                end)
        end
        try(1)
end

vim.keymap.set("n", "<leader>gd", goto_definition, { desc = "Go to definition" })

local function lsp_on_attach(ev)
        local client = vim.lsp.get_client_by_id(ev.data.client_id)
        if not client then
                return
        end

        local bufnr = ev.buf
        local opts = { noremap = true, silent = true, buffer = bufnr }

        vim.keymap.set("n", "<leader>gD", vim.lsp.buf.definition, opts)

        vim.keymap.set("n", "<leader>gS", function()
                vim.cmd("vsplit")
                vim.lsp.buf.definition()
        end, opts)

        vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, opts)
        vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts)

        vim.keymap.set("n", "<leader>D", function()
                vim.diagnostic.open_float({ scope = "line" })
        end, opts)
        vim.keymap.set("n", "<leader>d", function()
                vim.diagnostic.open_float({ scope = "cursor" })
        end, opts)
        vim.keymap.set("n", "<leader>nd", function()
                vim.diagnostic.jump({ count = 1 })
        end, opts)

        vim.keymap.set("n", "<leader>pd", function()
                vim.diagnostic.jump({ count = -1 })
        end, opts)

        vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)

        vim.keymap.set("n", "<leader>fd", function()
                require("fzf-lua").lsp_definitions({ jump_to_single_result = true })
        end, opts)
        vim.keymap.set("n", "<leader>fr", function()
                require("fzf-lua").lsp_references()
        end, opts)
        vim.keymap.set("n", "<leader>ft", function()
                require("fzf-lua").lsp_typedefs()
        end, opts)
        vim.keymap.set("n", "<leader>fs", function()
                require("fzf-lua").lsp_document_symbols()
        end, opts)
        vim.keymap.set("n", "<leader>fw", function()
                require("fzf-lua").lsp_workspace_symbols()
        end, opts)
        vim.keymap.set("n", "<leader>fi", function()
                require("fzf-lua").lsp_implementations()
        end, opts)

        if client:supports_method("textDocument/codeAction", bufnr) then
                vim.keymap.set("n", "<leader>oi", function()
                        vim.lsp.buf.code_action({
                                context = { only = { "source.organizeImports" }, diagnostics = {} },
                                apply = true,
                                bufnr = bufnr,
                        })
                        vim.defer_fn(function()
                                vim.lsp.buf.format({ bufnr = bufnr })
                        end, 50)
                end, opts)
        end
end

local augroup = vim.api.nvim_create_augroup("LspConfig", { clear = true })
vim.api.nvim_create_autocmd("LspAttach", { group = augroup, callback = lsp_on_attach })

vim.keymap.set("n", "<leader>q", function()
        vim.diagnostic.setloclist({ open = true })
end, { desc = "Open diagnostic list" })
vim.keymap.set("n", "<leader>dl", vim.diagnostic.open_float, { desc = "Show line diagnostics" })

require("blink.cmp").setup({
        keymap = {
                preset = "none",
                ["<C-Space>"] = { "show", "hide" },
                -- Tab accepts the highlighted suggestion (or jumps through a snippet);
                -- Enter is left alone so it always just inserts a newline.
                ["<Tab>"] = { "accept", "snippet_forward", "fallback" },
                ["<S-Tab>"] = { "snippet_backward", "fallback" },
                -- arrows (and C-j / C-k) move through the suggestions
                ["<Down>"] = { "select_next", "fallback" },
                ["<Up>"] = { "select_prev", "fallback" },
                ["<C-j>"] = { "select_next", "fallback" },
                ["<C-k>"] = { "select_prev", "fallback" },
        },
        appearance = { nerd_font_variant = "mono" },
        completion = {
                menu = { auto_show = true },
                -- first item is highlighted; moving with arrows doesn't insert text until Tab
                list = { selection = { preselect = true, auto_insert = false } },
        },
        sources = { default = { "lsp", "path", "buffer", "snippets" } },
        snippets = {
                expand = function(snippet)
                        require("luasnip").lsp_expand(snippet)
                end,
        },

        fuzzy = {
                implementation = "prefer_rust",
                prebuilt_binaries = { download = true },
        },
})

vim.lsp.config["*"] = {
        capabilities = require("blink.cmp").get_lsp_capabilities(),
}

vim.lsp.config("lua_ls", {
        settings = {
                Lua = {
                        diagnostics = { globals = { "vim" } },
                        telemetry = { enable = false },
                },
        },
})
vim.lsp.config("pyright", {})
vim.lsp.config("bashls", {})
vim.lsp.config("ts_ls", {})
vim.lsp.config("gopls", {})
vim.lsp.config("clangd", {})

vim.g.rustaceanvim = {
        server = {
                default_settings = {
                        ["rust-analyzer"] = {
                                check = {
                                        command = "clippy",
                                },
                        },
                },
        },
}

-- Haskell Tools
vim.api.nvim_create_autocmd("FileType", {
        pattern = { "haskell", "lhaskell", "cabal", "cabalproject" },
        callback = function()
                local ht = require("haskell-tools")
                local bufnr = vim.api.nvim_get_current_buf()
                local opts = { noremap = true, silent = true, buffer = bufnr }

                vim.keymap.set("n", "<leader>cl", ht.lsp.codelens.run, opts)
                vim.keymap.set("n", "<leader>hs", ht.hoogle.hoogle_signature, opts)
                vim.keymap.set("n", "<leader>ea", ht.lsp.buf_eval_all, opts)
                vim.keymap.set("n", "<leader>rr", ht.repl.toggle, opts)
                vim.keymap.set("n", "<leader>rf", function()
                        ht.repl.toggle(vim.api.nvim_buf_get_name(0))
                end, opts)
                vim.keymap.set("n", "<leader>rq", ht.repl.quit, opts)
        end,
})

-- Java (nvim-jdtls)
local function java_bundles()
        local mason = vim.fn.stdpath("data") .. "/mason/packages"
        local bundles = vim.fn.glob(mason .. "/java-debug-adapter/extension/server/com.microsoft.java.debug.plugin-*.jar", true, true)
        local excluded = { "com.microsoft.java.test.runner-jar-with-dependencies.jar", "jacocoagent.jar" }
        for _, jar in ipairs(vim.fn.glob(mason .. "/java-test/extension/server/*.jar", true, true)) do
                if not vim.tbl_contains(excluded, vim.fs.basename(jar)) then
                        table.insert(bundles, jar)
                end
        end
        return bundles
end

vim.api.nvim_create_autocmd("FileType", {
        pattern = "java",
        callback = function(args)
                vim.opt_local.tabstop = 4
                vim.opt_local.shiftwidth = 4
                vim.opt_local.softtabstop = 4

                -- build files first, then the dir holding src/ (plain IntelliJ/lab projects), then git
                local root_dir = vim.fs.root(args.buf, {
                        { "mvnw", "gradlew", "pom.xml", "build.gradle", "build.gradle.kts" },
                        "src",
                        ".git",
                }) or vim.fs.dirname(vim.api.nvim_buf_get_name(args.buf))
                local workspace = vim.fn.stdpath("cache") .. "/jdtls-workspace/" .. root_dir:gsub("/", "_")
                -- without this, build-tool-less projects get one source root per package dir
                -- (ignored for Maven/Gradle projects)
                local source_paths = vim.uv.fs_stat(root_dir .. "/src") and { "src" } or nil

                local jdtls = require("jdtls")
                jdtls.start_or_attach({
                        cmd = { vim.fn.stdpath("data") .. "/mason/bin/jdtls", "-data", workspace },
                        root_dir = root_dir,
                        capabilities = require("blink.cmp").get_lsp_capabilities(),
                        init_options = { bundles = java_bundles() },
                        settings = {
                                java = {
                                        project = { sourcePaths = source_paths },
                                        signatureHelp = { enabled = true },
                                        contentProvider = { preferred = "fernflower" },
                                        inlayHints = { parameterNames = { enabled = "all" } },
                                        sources = {
                                                organizeImports = { starThreshold = 9999, staticStarThreshold = 9999 },
                                        },
                                },
                        },
                        on_attach = function(_, bufnr)
                                jdtls.setup_dap({ hotcodereplace = "auto" })

                                local opts = { noremap = true, silent = true, buffer = bufnr }
                                vim.keymap.set("n", "<leader>jo", jdtls.organize_imports, opts)
                                vim.keymap.set({ "n", "v" }, "<leader>jv", jdtls.extract_variable, opts)
                                vim.keymap.set({ "n", "v" }, "<leader>jc", jdtls.extract_constant, opts)
                                vim.keymap.set("v", "<leader>jm", function()
                                        jdtls.extract_method(true)
                                end, opts)
                                vim.keymap.set("n", "<leader>jt", jdtls.test_nearest_method, opts)
                                vim.keymap.set("n", "<leader>jT", jdtls.test_class, opts)

                                vim.api.nvim_create_autocmd("BufWritePre", {
                                        buffer = bufnr,
                                        callback = function()
                                                pcall(vim.lsp.buf.format, {
                                                        bufnr = bufnr,
                                                        timeout_ms = 2000,
                                                        filter = function(c)
                                                                return c.name == "jdtls"
                                                        end,
                                                })
                                        end,
                                })
                        end,
                })
        end,
})

do
        local luacheck = require("efmls-configs.linters.luacheck")
        local stylua = require("efmls-configs.formatters.stylua")

        local flake8 = require("efmls-configs.linters.flake8")
        local black = require("efmls-configs.formatters.black")

        local prettier_d = require("efmls-configs.formatters.prettier_d")
        local eslint_d = require("efmls-configs.linters.eslint_d")

        local fixjson = require("efmls-configs.formatters.fixjson")

        local shellcheck = require("efmls-configs.linters.shellcheck")
        local shfmt = require("efmls-configs.formatters.shfmt")

        local clang_tidy = require("efmls-configs.linters.clang_tidy")
        local clangfmt = require("efmls-configs.formatters.clang_format")

        local go_revive = require("efmls-configs.linters.go_revive")
        local gofumpt = require("efmls-configs.formatters.gofumpt")
        
        -- Custom definition for hlint as it is missing in efmls-configs
        local hlint = {
                linterCanDetect = "1",
                linterCommand = "hlint --json ${INPUT}",
                linterStdin = false,
                linterFormats = { "%f:%l:%c: %m" },
                linterSource = "hlint",
        }
        local fourmolu = require("efmls-configs.formatters.fourmolu")

        vim.lsp.config("efm", {
                filetypes = {
                        "c", "cpp", "css", "go", "html", "javascript", "javascriptreact",
                        "json", "jsonc", "lua", "markdown", "python", "sh",
                        "typescript", "typescriptreact", "vue", "svelte", "haskell",
                },
                init_options = { documentFormatting = true },
                settings = {
                        languages = {
                                c = { clangfmt, clang_tidy },
                                go = { gofumpt, go_revive },
                                cpp = { clangfmt, clang_tidy },
                                css = { prettier_d },
                                html = { prettier_d },
                                javascript = { eslint_d, prettier_d },
                                javascriptreact = { eslint_d, prettier_d },
                                json = { eslint_d, fixjson },
                                jsonc = { eslint_d, fixjson },
                                lua = { luacheck, stylua },
                                markdown = { prettier_d },
                                python = { flake8, black },
                                sh = { shellcheck, shfmt },
                                typescript = { eslint_d, prettier_d },
                                typescriptreact = { eslint_d, prettier_d },
                                vue = { eslint_d, prettier_d },
                                svelte = { eslint_d, prettier_d },
                                haskell = { hlint, fourmolu },
                        },
                },
        })
end

vim.lsp.enable({
        "lua_ls",
        "pyright",
        "bashls",
        "ts_ls",
        "gopls",
        "clangd",
        "efm",
})

-- Colorscheme, Lualine, Bufferline (Catppuccin Mocha + mauve, see lua/ui/theme.lua)
require("ui.theme")

-- WhichKey, Dressing, IBL, Harpoon, Neogit
require("which-key").setup({})
require("dressing").setup({})
require("ibl").setup()
require("harpoon").setup()
require("neogit").setup({})

-- Markdown rendering in the buffer; off until toggled with <leader>r (see config/runner.lua)
require("render-markdown").setup({
        enabled = false,
        -- render the cursor line too; raw markdown only comes back in insert mode
        anti_conceal = { enabled = false },
        -- headings: '#'s become an icon, text sits in a coloured box
        heading = {
                width = "block",
                left_pad = 1,
                right_pad = 2,
        },
        -- code/terminal blocks: boxed, with the language label on the top border
        code = {
                style = "full",
                width = "block",
                min_width = 60,
                left_pad = 2,
                right_pad = 2,
                border = "thick",
        },
})

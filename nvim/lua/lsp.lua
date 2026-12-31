local cargo_bin = vim.fn.expand("~/.cargo/bin")
if vim.fn.isdirectory(cargo_bin) == 1 then
    vim.env.PATH = cargo_bin .. ":" .. vim.env.PATH
end

local erg_root = vim.fn.expand("~/.erg")
if vim.fn.isdirectory(erg_root) == 1 then
    vim.env.ERG_PATH = erg_root
end

local severity = vim.diagnostic.severity
local sign_groups = {
    [severity.ERROR] = "DiagnosticSignError",
    [severity.WARN]  = "DiagnosticSignWarn",
    [severity.INFO]  = "DiagnosticSignInfo",
    [severity.HINT]  = "DiagnosticSignHint",
}

vim.diagnostic.config({
    virtual_text = {
        prefix  = "",
        spacing = 4,
    },
    signs = {
        text = {
            [severity.ERROR] = "E",
            [severity.WARN]  = "W",
            [severity.INFO]  = "I",
            [severity.HINT]  = "H",
        },
        texthl = sign_groups,
        numhl  = sign_groups,
    },
    underline        = true,
    update_in_insert = false,
    severity_sort    = true,
    float = {
        border = "single",
        source = "always",
    },
})

local lsp_attach = function(_, bufnr)
    vim.keymap.set("n", "gd",         vim.lsp.buf.definition,     { buffer = bufnr, desc = "Go to definition" })
    vim.keymap.set("n", "gD",         vim.lsp.buf.declaration,    { buffer = bufnr, desc = "Go to declaration" })
    vim.keymap.set("n", "gi",         vim.lsp.buf.implementation, { buffer = bufnr, desc = "Go to implementation" })
    vim.keymap.set("n", "gr",         vim.lsp.buf.references,     { buffer = bufnr, desc = "Go to references" })
    vim.keymap.set("n", "K", function()
        vim.lsp.buf.hover({ border = "single" })
    end, { buffer = bufnr, desc = "Hover docs" })
    vim.keymap.set("n", "gK", function()
        vim.lsp.buf.signature_help({ border = "single" })
    end, { buffer = bufnr, desc = "Signature help" })
    vim.keymap.set("n", "gl",         vim.diagnostic.open_float,  { buffer = bufnr, desc = "Open diagnostic float" })
    vim.keymap.set("n", "[d", function()
        vim.diagnostic.jump({ count = -1, float = true })
    end, { buffer = bufnr, desc = "Previous diagnostic" })
    vim.keymap.set("n", "]d", function()
        vim.diagnostic.jump({ count = 1, float = true })
    end, { buffer = bufnr, desc = "Next diagnostic" })
    vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename,         { buffer = bufnr, desc = "Rename symbol" })
    vim.keymap.set({ "n", "v" }, "<leader>ca", vim.lsp.buf.code_action, { buffer = bufnr, desc = "Code action" })
    vim.keymap.set("n", "<leader>f", function()
        vim.lsp.buf.format({ async = true })
    end, { buffer = bufnr, desc = "Format buffer" })
end

local ok, cmp = pcall(require, "cmp_nvim_lsp")
local capabilities = ok and cmp.default_capabilities() or vim.lsp.protocol.make_client_capabilities()
if ok then
    capabilities.textDocument.completion.completionItem.snippetSupport = true
end

local function setup(name, config)
    local cmd        = config.cmd or { name }
    local executable = type(cmd) == "table" and cmd[1] or cmd
    if vim.fn.executable(executable) ~= 1 then return end
    local ok, err = pcall(function()
        vim.lsp.config(name, vim.tbl_extend("keep", config, {
            on_attach    = lsp_attach,
            capabilities = capabilities,
        }))
        vim.lsp.enable(name)
    end)
    if not ok then
        vim.notify(("LSP %s failed to set up: %s"):format(name, err), vim.log.levels.ERROR)
    end
end

setup("clangd", {
    cmd = {
        "clangd",
        "--background-index",
        "--clang-tidy",
        "--header-insertion=iwyu",
        "--completion-style=detailed",
        "--function-arg-placeholders=true",
        "--log=error",
    },
    filetypes    = { "c", "cpp", "objc", "objcpp", "cuda" },
    root_markers = { ".clangd", "compile_commands.json", "compile_flags.txt", ".git" },
    init_options = { fallbackFlags = { "-std=c17" } },
})

setup("rust_analyzer", {
    cmd       = { "rust-analyzer" },
    cmd_env   = { RA_LOG = "error" },
    filetypes = { "rust" },
    settings  = {
        ["rust-analyzer"] = {
            cargo = {
                allFeatures  = false,
                buildScripts = { enable = true },
            },
            checkOnSave = false,
            check       = { onSave = false },
            diagnostics = { enable = true },
            files       = { watcher = "client" },
        },
    },
    root_markers = { "Cargo.toml" },
})

setup("pylyzer", {
    cmd       = { "pylyzer", "--server" },
    filetypes = { "python" },
    settings  = {
        python = {
            diagnostics     = true,
            inlayHints      = true,
            smartCompletion = true,
            checkOnType     = false,
        },
    },
    root_markers = { "pyproject.toml", "setup.py", "setup.cfg", "requirements.txt", ".git", "Pipfile" },
})

setup("ruff", {
    cmd          = { "ruff", "server" },
    filetypes    = { "python" },
    root_markers = { "pyproject.toml", "ruff.toml", ".ruff.toml", ".git" },
    init_options = {
        settings = {
            configurationPreference = "filesystemFirst",
            lint    = { enable = true },
            format  = { enable = true },
        },
    },
})

setup("lua_ls", {
    cmd       = { "lua-language-server" },
    filetypes = { "lua" },
    settings  = {
        Lua = {
            runtime     = { version = "LuaJIT" },
            diagnostics = { globals = { "vim" } },
            workspace   = {
                library        = vim.api.nvim_get_runtime_file("", true),
                checkThirdParty = false,
            },
            telemetry = { enable = false },
        },
    },
})

setup("serve_d", {
    cmd       = { "serve-d" },
    filetypes = { "d" },
    root_markers = { "dub.json", "dub.sdl", ".git" },
})

setup("marksman", {
    cmd       = { "marksman", "server" },
    filetypes = { "markdown" },
    root_markers = { ".marksman.toml", ".git" },
})

setup("ols", {
    cmd       = { "ols" },
    filetypes = { "odin" },
    root_markers = { ".git" },
})

setup("c3lsp", {
    cmd       = { "c3lsp" },
    filetypes = { "c3" },
    root_markers = { ".git" },
})

vim.filetype.add({
    extension = { axo = "axo" },
})

setup("axo_lsp", {
    cmd          = { vim.fn.expand("~/bench/axo/target/release/axo-lsp") },
    filetypes    = { "axo" },
    root_markers = { ".git", "Cargo.toml" },
})
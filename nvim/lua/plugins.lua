local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.uv.fs_stat(lazypath) then
    local ok, err = pcall(vim.fn.system, {
        "git",
        "clone",
        "--filter=blob:none",
        "https://github.com/folke/lazy.nvim.git",
        "--branch=stable",
        lazypath,
    })
    if not ok or vim.v.shell_error ~= 0 then
        vim.notify("Failed to clone lazy.nvim: " .. tostring(err or vim.v.shell_error), vim.log.levels.ERROR)
    end
end
vim.opt.rtp:prepend(lazypath)

local function guarded(fn)
    return function(...)
        local ok, err = pcall(fn, ...)
        if not ok then
            vim.notify("Plugin failed to load: " .. err, vim.log.levels.ERROR)
        end
    end
end

require("lazy").setup({
    {
        "folke/snacks.nvim",
        priority = 1000,
        lazy = false,
        opts = {
            bigfile   = { enabled = true },
            notifier  = { enabled = true },
            quickfile = { enabled = true },
            picker    = { enabled = true, ui_select = true },
            indent    = { enabled = true },
            scroll    = {
                enabled = true,
                animate = {
                    easing = "outCubic",
                    duration = { step = 24, total = 360 },
                    fps = 120,
                },
                animate_repeat = {
                    delay = 120,
                    easing = "outQuad",
                    duration = { step = 10, total = 140 },
                    fps = 120,
                },
            },
            words     = { enabled = true },
            scratch   = { enabled = true },
            gitbrowse = { enabled = true },
            lazygit   = { enabled = true },
        },
        keys = {
            { "<leader>ff", function() require("snacks").picker.files({ hidden = true }) end,  desc = "Find files" },
            { "<leader>fg", function() require("snacks").picker.grep({ hidden = true }) end,   desc = "Live grep" },
            { "<leader>fb", function() require("snacks").picker.buffers() end,                 desc = "Buffers" },
            { "<leader>fh", function() require("snacks").picker.help() end,                    desc = "Help tags" },
            { "<leader>fr", function() require("snacks").picker.recent() end,                  desc = "Recent files" },
            { "<leader>.",  function() require("snacks").scratch() end,                        desc = "Toggle scratch buffer" },
            { "<leader>S",  function() require("snacks").scratch.select() end,                 desc = "Select scratch buffer" },
            { "<leader>gg", function() require("snacks").lazygit() end,                        desc = "Open lazygit" },
            { "<leader>go", function() require("snacks").gitbrowse() end,                      desc = "Open in browser" },
        },
    },

    {
        "stevearc/oil.nvim",
        keys = {
            { "-", "<cmd>Oil<CR>", desc = "Open parent directory" },
            { "<leader>e", "<cmd>leftabove vertical Oil<CR>", desc = "Open file tree (vsplit)" },
        },
        config = guarded(function()
            local oil = require("oil")
            local function copy(text)
                vim.fn.setreg("+", text)
                vim.notify("Copied: " .. text)
            end

            oil.setup({
                default_file_explorer = false,
                delete_to_trash = false,
                skip_confirm_for_simple_edits = true,
                view_options = { show_hidden = true },
                columns = { "icon", "permissions", "size", "mtime" },
                float = { padding = 2 },
                keymaps = {
                    ["q"]     = "actions.close",
                    ["<CR>"]  = "actions.select",
                    ["-"]     = "actions.parent",
                    ["_"]     = "actions.open_cwd",
                    ["<C-h>"] = false,
                    ["<C-l>"] = false,
                    ["g\\"]  = false,
                    ["gy"] = {
                        mode = "n",
                        desc = "Copy full path of entry",
                        callback = function()
                            local entry = oil.get_cursor_entry()
                            local dir = oil.get_current_dir()
                            if not entry or not dir then return end
                            local path = dir .. entry.name
                            if entry.type == "directory" then path = path .. "/" end
                            copy(path)
                        end,
                    },
                    ["gY"] = {
                        mode = "n",
                        desc = "Copy filename of entry",
                        callback = function()
                            local entry = oil.get_cursor_entry()
                            if entry then copy(entry.name) end
                        end,
                    },
                    ["Y"] = { "actions.copy_to_system_clipboard", mode = "n" },
                    ["P"] = { "actions.paste_from_system_clipboard", mode = "n" },
                },
            })
        end),
    },

    {
        "folke/which-key.nvim",
        event = "VeryLazy",
        config = guarded(function()
            require("which-key").setup({
                icons = { rules = false },
                spec = {
                    { "<leader>d", group = "Diagnostics" },
                    { "<leader>f", group = "Find / format" },
                    { "<leader>g", group = "Git" },
                    { "<leader>h", group = "Harpoon" },
                    { "<leader>o", group = "Open / files" },
                    { "<leader>s", group = "Source / search / terminal" },
                    { "<leader>t", group = "Terminal" },
                    { "<leader>y", group = "Yank" },
                    { "<leader>p", group = "Paste" },
                },
            })
        end),
    },

    {
        "saghen/blink.cmp",
        version = "1.*",
        event = { "InsertEnter", "CmdlineEnter" },
        dependencies = {
            "L3MON4D3/LuaSnip",
            "rafamadriz/friendly-snippets",
        },
        opts = {
            keymap = {
                preset = "default",
                ["<Tab>"]       = { "select_next", "snippet_forward", "fallback" },
                ["<S-Tab>"]     = { "select_prev", "snippet_backward", "fallback" },
                ["<CR>"]        = { "accept", "fallback" },
                ["<C-Space>"]   = { "show", "show_documentation", "hide_documentation" },
                ["<C-e>"]       = { "cancel", "fallback" },
                ["<C-b>"]       = { "scroll_documentation_up", "fallback" },
                ["<C-f>"]       = { "scroll_documentation_down", "fallback" },
                ["<C-k>"]       = { "show_signature", "hide_signature", "fallback" },
            },
            appearance = { nerd_font_variant = "mono" },
            completion = {
                documentation = {
                    auto_show = true,
                    auto_show_delay_ms = 300,
                    window = { border = "single" },
                },
                menu = { border = "single" },
            },
            fuzzy = { implementation = "prefer_rust" },
            signature = { enabled = true },
            snippets = { preset = "luasnip" },
            sources = { default = { "lsp", "path", "snippets", "buffer" } },
            cmdline = {
                enabled = true,
                keymap = { preset = "cmdline" },
                completion = {
                    menu = { auto_show = true },
                    ghost_text = { enabled = true },
                },
            },
        },
    },

    {
        "folke/flash.nvim",
        event = "VeryLazy",
        opts = {
            modes = {
                search = { enabled = true },
                char = { enabled = true },
            },
        },
        keys = {
            { "s", mode = { "n", "x", "o" }, function() require("flash").jump() end, desc = "Flash jump" },
            { "S", mode = { "n", "x", "o" }, function() require("flash").treesitter() end, desc = "Flash treesitter" },
            { "r", mode = "o", function() require("flash").remote() end, desc = "Remote flash" },
            { "R", mode = { "o", "x" }, function() require("flash").treesitter_search() end, desc = "Treesitter search" },
            { "<C-s>", mode = "c", function() require("flash").toggle() end, desc = "Toggle flash search" },
        },
    },

    {
        "folke/trouble.nvim",
        cmd = "Trouble",
        opts = {},
        keys = {
            { "<leader>dd", "<cmd>Trouble diagnostics toggle<cr>",                          desc = "Diagnostics" },
            { "<leader>db", "<cmd>Trouble diagnostics toggle filter.buf=0<cr>",             desc = "Buffer diagnostics" },
            { "<leader>ds", "<cmd>Trouble symbols toggle focus=false<cr>",                  desc = "Symbols" },
            { "<leader>dl", "<cmd>Trouble lsp toggle focus=false win.position=right<cr>",   desc = "LSP definitions / references" },
            { "<leader>dq", "<cmd>Trouble qflist toggle<cr>",                               desc = "Quickfix list" },
        },
    },

    {
        "akinsho/toggleterm.nvim",
        version = "*",
        keys = {
            { "<leader>tt", "<cmd>ToggleTerm<cr>",                                    desc = "Toggle floating terminal" },
            { "<leader>th", "<cmd>ToggleTerm size=15 direction=horizontal<cr>",       desc = "Toggle horizontal terminal" },
        },
        opts = {
            direction = "float",
            open_mapping = [[<c-\>]],
            start_in_insert = true,
            close_on_exit = true,
            shade_terminals = true,
        },
    },

    {
        "stevearc/conform.nvim",
        event = "BufWritePre",
        config = guarded(function()
            require("conform").setup({
                formatters_by_ft = {
                    lua        = { "stylua" },
                    rust       = { "rustfmt" },
                    python     = { "ruff_format" },
                    javascript = { "prettier" },
                    typescript = { "prettier" },
                    markdown   = { "prettier" },
                    odin       = { "odinfmt" },
                    c3         = { "c3fmt" },
                },
                format_on_save = {
                    lsp_format = "fallback",
                    async      = true,
                    timeout_ms = 1000,
                },
            })
        end),
    },

    {
        "nvim-treesitter/nvim-treesitter",
        branch = "master",
        lazy = false,
        build = ":TSUpdate",
        config = guarded(function()
            require("nvim-treesitter.configs").setup({
                ensure_installed = {
                    "c", "cpp", "rust", "python", "go",
                    "javascript", "typescript", "zig", "java",
                    "bash", "d", "lua", "vim", "vimdoc",
                    "markdown", "markdown_inline", "toml",
                },
                highlight = { enable = true },
                indent = { enable = false },
            })
        end),
    },

    {
        "nvim-treesitter/nvim-treesitter-textobjects",
        branch = "master",
        lazy = false,
        dependencies = { "nvim-treesitter/nvim-treesitter" },
        config = guarded(function()
            require("nvim-treesitter.configs").setup({
                textobjects = {
                    select = {
                        enable = true,
                        lookahead = true,
                        keymaps = {
                            ["af"] = "@function.outer",
                            ["if"] = "@function.inner",
                            ["ac"] = "@class.outer",
                            ["ic"] = "@class.inner",
                            ["aa"] = "@parameter.outer",
                            ["ia"] = "@parameter.inner",
                            ["ab"] = "@block.outer",
                            ["ib"] = "@block.inner",
                            ["al"] = "@loop.outer",
                            ["il"] = "@loop.inner",
                            ["ai"] = "@conditional.outer",
                            ["ii"] = "@conditional.inner",
                        },
                    },
                    move = {
                        enable = true,
                        set_jumps = true,
                        goto_next_start = {
                            ["]f"] = "@function.outer",
                            ["]c"] = "@class.outer",
                            ["]a"] = "@parameter.inner",
                        },
                        goto_previous_start = {
                            ["[f"] = "@function.outer",
                            ["[c"] = "@class.outer",
                            ["[a"] = "@parameter.inner",
                        },
                    },
                    swap = {
                        enable = true,
                        swap_next = { ["<leader>sn"] = "@parameter.inner" },
                        swap_previous = { ["<leader>sp"] = "@parameter.inner" },
                    },
                },
            })
        end),
    },

    {
        "ThePrimeagen/harpoon",
        branch = "harpoon2",
        dependencies = { "nvim-lua/plenary.nvim" },
        config = guarded(function()
            local harpoon = require("harpoon")
            harpoon:setup()
            vim.keymap.set("n", "<leader>ha", function() harpoon:list():add() end, { desc = "Harpoon: pin current file" })
            vim.keymap.set("n", "<leader>hh", function() harpoon.ui:toggle_quick_menu(harpoon:list()) end, { desc = "Harpoon: open menu" })
            vim.keymap.set("n", "<leader>1", function() harpoon:list():select(1) end, { desc = "Harpoon: jump to pin 1" })
            vim.keymap.set("n", "<leader>2", function() harpoon:list():select(2) end, { desc = "Harpoon: jump to pin 2" })
            vim.keymap.set("n", "<leader>3", function() harpoon:list():select(3) end, { desc = "Harpoon: jump to pin 3" })
            vim.keymap.set("n", "<leader>4", function() harpoon:list():select(4) end, { desc = "Harpoon: jump to pin 4" })
        end),
    },

    {
        "lewis6991/gitsigns.nvim",
        event = { "BufReadPre", "BufNewFile" },
        config = guarded(function()
            require("gitsigns").setup({})
        end),
        keys = {
            { "<leader>gs", function() require("gitsigns").stage_hunk() end,             desc = "Stage hunk" },
            { "<leader>gr", function() require("gitsigns").reset_hunk() end,             desc = "Reset hunk" },
            { "<leader>gp", function() require("gitsigns").preview_hunk() end,           desc = "Preview hunk" },
            { "<leader>gb", function() require("gitsigns").blame_line({ full = true }) end, desc = "Blame line" },
            { "<leader>gn", function() require("gitsigns").nav_hunk("next") end,         desc = "Next git hunk" },
            { "<leader>gN", function() require("gitsigns").nav_hunk("prev") end,         desc = "Previous git hunk" },
        },
    },

    {
        "MagicDuck/grug-far.nvim",
        cmd = "GrugFar",
        keys = {
            { "<leader>sr", function() require("grug-far").open() end, desc = "Search and replace (project)" },
        },
        config = guarded(function()
            require("grug-far").setup({})
        end),
    },

    {
        "MeanderingProgrammer/render-markdown.nvim",
        ft = "markdown",
        dependencies = {
            "nvim-treesitter/nvim-treesitter",
            "nvim-tree/nvim-web-devicons",
        },
        opts = {},
    },

    {
        "folke/todo-comments.nvim",
        event = { "BufReadPost", "BufNewFile" },
        dependencies = { "nvim-lua/plenary.nvim" },
        keys = {
            { "<leader>ft", "<cmd>TodoQuickFix<CR>", desc = "Todo comments" },
        },
        config = guarded(function()
            require("todo-comments").setup({})
        end),
    },

    {
        "nvim-mini/mini.surround",
        event = "VeryLazy",
        config = guarded(function()
            require("mini.surround").setup({})
        end),
    },

    {
        "windwp/nvim-autopairs",
        event = "InsertEnter",
        config = guarded(function()
            require("nvim-autopairs").setup({})
        end),
    },

    {
        "tpope/vim-sleuth",
        lazy = false,
    },
}, {
    rocks = { enabled = false },
})
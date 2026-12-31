-- lua/keymaps.lua

local map = vim.keymap.set

map("n", "<Esc>", "<cmd>nohlsearch<CR>", { desc = "Clear search highlight" })

map("n", "<C-h>", "<C-w>h", { desc = "Go to left window" })
map("n", "<C-j>", "<C-w>j", { desc = "Go to lower window" })
map("n", "<C-k>", "<C-w>k", { desc = "Go to upper window" })
map("n", "<C-l>", "<C-w>l", { desc = "Go to right window" })

map("n", "<C-Up>", "<cmd>resize +2<CR>", { desc = "Increase window height" })
map("n", "<C-Down>", "<cmd>resize -2<CR>", { desc = "Decrease window height" })
map("n", "<C-Left>", "<cmd>vertical resize -2<CR>", { desc = "Decrease window width" })
map("n", "<C-Right>", "<cmd>vertical resize +2<CR>", { desc = "Increase window width" })

map("v", "J", ":m '>+1<CR>gv=gv", { desc = "Move selection down" })
map("v", "K", ":m '<-2<CR>gv=gv", { desc = "Move selection up" })

map("n", "<C-d>", "<C-d>", { desc = "Scroll down half page" })
map("n", "<C-u>", "<C-u>", { desc = "Scroll up half page" })
map("n", "n", "nzzzv")
map("n", "N", "Nzzzv")

map("n", "<leader>q", vim.diagnostic.setloclist, { desc = "Open diagnostic list" })

map("t", "<Esc><Esc>", "<C-\\><C-n>", { desc = "Exit terminal mode" })

map("n", "<leader>w", "<cmd>w<CR>", { desc = "Save file" })

map("n", "gf", "<cmd>e <cfile><CR>", { desc = "Go to file under cursor" })
map("n", "gF", "<cmd>tab e <cfile><CR>", { desc = "Go to file in new tab" })

map("n", "<leader>so", function()
    local ok, err = pcall(vim.cmd.source)
    if ok then
        vim.notify("Config reloaded", vim.log.levels.INFO)
    else
        vim.notify("Config reload failed: " .. tostring(err), vim.log.levels.ERROR)
    end
end, { desc = "Source config" })

map("n", "<leader>st", function()
    vim.cmd("belowright split | terminal")
end, { desc = "Open terminal" })

map("n", "<leader>j", "<cmd>cnext<CR>", { desc = "Next quickfix" })
map("n", "<leader>k", "<cmd>cprev<CR>", { desc = "Prev quickfix" })

map({ "n", "v" }, "<leader>y", '"+y', { desc = "Copy to system clipboard" })
map({ "n", "v" }, "<leader>Y", '"+Y', { desc = "Copy line to system clipboard" })
map("n", "<leader>p", '"+p', { desc = "Paste from system clipboard" })
map("n", "<leader>P", '"+P', { desc = "Paste before from system clipboard" })

map("n", "<leader>od", function()
    vim.ui.input({ prompt = "Open directory: ", default = vim.fn.getcwd(), completion = "dir" }, function(input)
        if input and #input > 0 then
            vim.cmd("edit " .. vim.fn.fnameescape(input))
        end
    end)
end, { desc = "Open directory" })

map("n", "-", "<cmd>Oil<CR>", { desc = "Open parent directory" })

local function file_target()
    local cfile = vim.fn.expand("<cfile>")
    if cfile ~= "" then
        local path = vim.fn.fnamemodify(cfile, ":p")
        if vim.uv.fs_stat(path) then return path end
    end
    local name = vim.api.nvim_buf_get_name(0)
    if name ~= "" then
        local path = vim.fn.fnamemodify(name, ":p")
        if vim.uv.fs_stat(path) then return path end
    end
    vim.notify("No file under cursor", vim.log.levels.WARN)
end

local function copy_text(text)
    vim.fn.setreg("+", text)
    vim.notify("Copied: " .. text)
end

map("n", "<leader>oc", function()
    local path = file_target()
    if path then copy_text(path) end
end, { desc = "Copy file path under cursor" })

map("n", "<leader>on", function()
    local path = file_target()
    if path then copy_text(vim.fn.fnamemodify(path, ":t")) end
end, { desc = "Copy filename under cursor" })

map("n", "<leader>of", function()
    local path = file_target()
    if not path then return end
    local ok, oil = pcall(require, "oil")
    if not ok then
        vim.notify("Oil is not available: " .. tostring(oil), vim.log.levels.ERROR)
        return
    end
    oil.open(vim.fn.fnamemodify(path, ":h"))
end, { desc = "Reveal file in Oil" })
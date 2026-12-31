local function mode_label()
    local keys = vim.fn.mode(1)
    if keys == "n" then return "" end
    local map = {
        i  = "INS",
        R  = "REP",
        v  = "VIS",
        V  = "V-L",
        ["\22"] = "V-B",
        c  = "CMD",
        t  = "TRM",
    }
    return " " .. (map[keys] or keys:upper()) .. " "
end

local function render()
    return table.concat({
        " %f",
        "%m",
        "%=%#ModeMsg#",
        mode_label(),
        "%* %y",
        " %l:%c ",
    })
end

function _G.NvimStatusline()
    return render()
end

vim.o.statusline = "%!v:lua.NvimStatusline()"

return { render = render }

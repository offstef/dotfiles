local accent = "#ff8c1a"

-- Convert every hex color in the palette to the gray of equal luminance
local function to_gray(t)
    for k, v in pairs(t) do
        if type(v) == "table" then
            to_gray(v)
        elseif type(v) == "string" and v:match("^#%x%x%x%x%x%x$") then
            local r, g, b = tonumber(v:sub(2, 3), 16), tonumber(v:sub(4, 5), 16), tonumber(v:sub(6, 7), 16)
            local l = math.floor(0.299 * r + 0.587 * g + 0.114 * b + 0.5)
            t[k] = string.format("#%02x%02x%02x", l, l, l)
        end
    end
end

return {
    "folke/tokyonight.nvim",
    lazy = false,
    priority = 1000,
    config = function()
        require("tokyonight").setup({
            style = "night",
            transparent = true,
            styles = { floats = "transparent" },
            on_colors = function(c)
                to_gray(c)
                -- Orange accent: keywords, current line number, search, matching paren, errors
                c.orange, c.purple, c.magenta, c.red, c.red1, c.error = accent, accent, accent, accent, accent, accent
            end,
        })
        vim.cmd.colorscheme("tokyonight")
    end
}

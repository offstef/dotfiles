return {
    "stevearc/oil.nvim",
    lazy = false,
    keys = { { "-", "<cmd>Oil<CR>", desc = "Open parent directory" } },
    opts = {
        delete_to_trash = true,
        skip_confirm_for_simple_edits = true,
        keymaps = { ["<C-s>"] = false },
    },
}

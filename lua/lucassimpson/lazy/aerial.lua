return {
    "stevearc/aerial.nvim",
    lazy = false,
    dependencies = {
        "nvim-treesitter/nvim-treesitter",
        "nvim-tree/nvim-web-devicons",
    },
    opts = {
        lazy_load = false,
        attach_mode = "global",

        open_automatic = function(bufnr)
            return vim.api.nvim_buf_line_count(bufnr) >= 200
                and vim.o.columns >= 120
        end,

        layout = {
            default_direction = "right",
            placement = "edge",
            min_width = 20,
            max_width = 35,
            resize_to_content = true,
        },

        close_automatic_events = {
            "unsupported",
            "switch_buffer",
        },

        show_guides = true,
        highlight_closest = true,
        highlight_on_hover = true,
        close_on_select = false,
    },
    keys = {
        {
            "<leader>a",
            "<cmd>AerialToggle!<cr>",
            desc = "Toggle Aerial",
        },
    },
}

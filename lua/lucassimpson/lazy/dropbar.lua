return {
    "Bekaboo/dropbar.nvim",
    lazy = false,
    opts = {
        icons = {
            enable = true,
            ui = {
                bar = {
                    separator = " › ",
                    extends = "…",
                },
                menu = {
                    separator = " ",
                    indicator = "› ",
                },
            },
        },
        bar = {
            hover = true,
            truncate = true,
            padding = {
                left = 1,
                right = 1,
            },
        },
        menu = {
            preview = true,
            hover = true,
        },
    },
}

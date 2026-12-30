return {
    "folke/snacks.nvim",
    priority = 1000,
    lazy = false,

    opts = {
        notifier = { enabled = true },
        input = { enabled = true },

        indent = { enabled = true },
        statuscolumn = { enabled = true },
        scroll = { enabled = true },

        dashboard = {
            enabled = true,

            preset = {
                keys = {
                    {
                        icon = "󰒋 ",
                        key = "l",
                        desc = "LSP Actions (<leader>pl)",
                        action = function()
                            require("lsp_picker").open()
                        end,
                    },
                    {
                        icon = "󰒕 ",
                        key = "s",
                        desc = "Symbols (<leader>ps)",
                        action = function()
                            require("aerial").snacks_picker()
                        end,
                    },
                    {
                        icon = "",
                        key = "c",
                        desc = "Neovim Config",
                        action = function()
                            vim.cmd("cd ~/.config/nvim")
                            Snacks.picker.files()
                        end
                    },
                    {
                        icon = "",
                        key = "g",
                        desc = "Neogit (leader<ng>)",
                        action = function()
                            require('neogit').open()
                        end,
                    },
                    {
                        icon = " ",
                        key = "d",
                        desc = "Diagnostics",
                        action = function()
                            Snacks.picker.diagnostics()
                        end,
                    }
                },
            },
        },

        bigfile = { enabled = true },
        quickfile = { enabled = true },

        picker = { enabled = true },
        explorer = { enabled = false },
        scope = { enabled = false },

        words = { enabled = true },
        lazygit = { enabled = true },
    },

    keys = {
        {
            "<leader>n",
            function()
                Snacks.notifier.show_history()
            end,
            desc = "Notification History",
        },

        {
            "<leader>pf",
            function()
                Snacks.picker.files()
            end,
        },
        {
            "<leader>g",
            function()
                local cwd = vim.fn.getcwd()
                print(cwd)
                local picker = require('lucassimpson.config.lspicker')
                picker.LspPicker(Snacks)
            end
        }
    },
}

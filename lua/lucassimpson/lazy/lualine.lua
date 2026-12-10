return {
    "nvim-lualine/lualine.nvim",
    config = function()
        local harpoon_files = require 'harpoon_files'

        require("lualine").setup({
            options = {
                theme = "base16",
                section_separators = "",
                component_separators = "",
            },
            sections = {
                lualine_c = {
                    {harpoon_files.lualine_component}
                }
            }
        })
    end
}

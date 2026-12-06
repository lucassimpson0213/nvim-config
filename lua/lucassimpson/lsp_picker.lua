local M = {}

function M.open()
    local picker = require("snacks").picker

    local actions = {
        { name = "Workspace Symbols", run = picker.lsp_workspace_symbols },
        { name = "Document Symbols",  run = picker.lsp_symbols },
        { name = "References",        run = picker.lsp_references },
        { name = "Implementations",   run = picker.lsp_implementations },
        { name = "Definitions",       run = picker.lsp_definitions },
        { name = "Type Definitions",  run = picker.lsp_type_definitions },
        { name = "Diagnostics",       run = picker.diagnostics },
        { name = "Code Actions",       run = vim.lsp.buf.code_action },
        { name = "Rename",            run = vim.lsp.buf.rename },
        { name = "Hover",             run = vim.lsp.buf.hover },
        { name = "Signature Help",    run = vim.lsp.buf.signature_help },
        { name = "Format Buffer",     run = function()
            vim.lsp.buf.format({ async = true })
        end },
        { name = "Jump List",         run = picker.jumps },
    }

    picker.select(actions, {
        prompt = "LSP Actions",
        format_item = function(item)
            return item.name
        end,
    }, function(item)
        if item then
            vim.schedule(function()
                item.run()
            end)
        end
    end)
end

return M

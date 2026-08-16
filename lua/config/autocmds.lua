local group = vim.api.nvim_create_augroup("UserConfig", {
    clear = true,
})

--------------------------------------------------
-- Highlight on yank
--------------------------------------------------

vim.api.nvim_create_autocmd("TextYankPost", {

    group = group,

    callback = function()
        vim.highlight.on_yank({
            timeout = 200,
        })
    end,

})

--------------------------------------------------
-- Restore cursor position
--------------------------------------------------

vim.api.nvim_create_autocmd("BufReadPost", {

    group = group,

    callback = function()
        local mark = vim.api.nvim_buf_get_mark(0, '"')
        local line_count = vim.api.nvim_buf_line_count(0)

        if mark[1] > 0 and mark[1] <= line_count then
            pcall(vim.api.nvim_win_set_cursor, 0, mark)
        end
    end,

})

--------------------------------------------------
-- LSP Keymaps
--------------------------------------------------

vim.api.nvim_create_autocmd("LspAttach", {

    group = group,

    callback = function(args)
        local map = vim.keymap.set

        local opts = {
            buffer = args.buf,
            silent = true,
        }

        --------------------------------------------------
        -- Navigation
        --------------------------------------------------

        map("n", "gd", vim.lsp.buf.definition, opts)
        map("n", "gD", vim.lsp.buf.declaration, opts)
        map("n", "gr", vim.lsp.buf.references, opts)
        map("n", "gi", vim.lsp.buf.implementation, opts)
        map("n", "gt", vim.lsp.buf.type_definition, opts)

        --------------------------------------------------
        -- Documentation
        --------------------------------------------------

        map("n", "K", vim.lsp.buf.hover, opts)
        map("n", "<C-k>", vim.lsp.buf.signature_help, opts)

        --------------------------------------------------
        -- Refactoring
        --------------------------------------------------

        map("n", "<leader>rn", vim.lsp.buf.rename, opts)
        map("n", "<leader>ca", vim.lsp.buf.code_action, opts)

        --------------------------------------------------
        -- Diagnostics
        --------------------------------------------------

        map("n", "[d", vim.diagnostic.goto_prev, opts)
        map("n", "]d", vim.diagnostic.goto_next, opts)
        map("n", "<leader>d", vim.diagnostic.open_float, opts)

        --------------------------------------------------
        -- Workspace
        --------------------------------------------------

        map("n", "<leader>wa", vim.lsp.buf.add_workspace_folder, opts)
        map("n", "<leader>wr", vim.lsp.buf.remove_workspace_folder, opts)
        map("n", "<leader>wl", function()
            print(vim.inspect(vim.lsp.buf.list_workspace_folders()))
        end, opts)

        --------------------------------------------------
        -- Formatting
        --------------------------------------------------

        map("n", "<leader>cf", function()
            vim.lsp.buf.format({
                async = true,
            })
        end, opts)
    end,

})

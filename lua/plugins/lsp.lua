return {
    {
        "neovim/nvim-lspconfig",

        event = {
            "BufReadPre",
            "BufNewFile",
        },

        dependencies = {
            "saghen/blink.cmp",
        },

        config = function()
            local capabilities = vim.lsp.protocol.make_client_capabilities()

            local ok, blink = pcall(require, "blink.cmp")
            if ok then
                capabilities = blink.get_lsp_capabilities(capabilities)
            end

            vim.lsp.config("lua_ls", {

                capabilities = capabilities,

                on_attach = on_attach,

                settings = {

                    Lua = {

                        runtime = {

                            version = "LuaJIT",

                        },

                        diagnostics = {

                            globals = {
                                "vim",
                            },

                        },

                        workspace = {

                            checkThirdParty = false,

                            library = vim.api.nvim_get_runtime_file("", true),

                        },

                        telemetry = {

                            enable = false,

                        },

                    },

                },

            })

            local servers = {

                "bashls",
                "jsonls",
                "yamlls",
                "dockerls",
                "lemminx",

            }

            for _, server in ipairs(servers) do
                vim.lsp.config(server, {

                    capabilities = capabilities,

                    on_attach = on_attach,

                })
            end

            vim.lsp.enable("lua_ls")

            for _, server in ipairs(servers) do
                vim.lsp.enable(server)
            end
        end,
    },
}

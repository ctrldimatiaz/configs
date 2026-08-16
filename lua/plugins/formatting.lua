return {
    {
        "stevearc/conform.nvim",

        event = {
            "BufWritePre",
        },

        cmd = {
            "ConformInfo",
        },

        opts = {

            notify_on_error = true,

            format_on_save = function(bufnr)
                local disable_filetypes = {
                    c = true,
                    cpp = true,
                }

                return {

                    timeout_ms = 3000,

                    lsp_fallback = not disable_filetypes[vim.bo[bufnr].filetype],

                }
            end,

            formatters_by_ft = {

                lua = {
                    "stylua",
                },

                rust = {
                    "rustfmt",
                },

                go = {
                    "goimports",
                    "gofmt",
                },

                gomod = {
                    "goimports",
                },
                sql = {
                    "sql_formatter",
                },

                json = {
                    "prettierd",
                    "prettier",
                },
                yaml = {
                    "prettierd",
                    "prettier",
                },
                markdown = {
                    "prettierd",
                    "prettier",
                },
                html = {
                    "prettier",
                },

                css = {
                    "prettier",
                },

                javascript = {
                    "prettierd",
                    "prettier",
                },
                typescript = {
                    "prettierd",
                    "prettier",
                },

                toml = {
                    "taplo",
                },

                sh = {
                    "shfmt",
                },

                dockerfile = {
                    "dockerfmt",
                },

            },

        },

    },

}

return {

    {

        "mfussenegger/nvim-lint",

        event = {

            "BufReadPre",

            "BufNewFile",

        },

        config = function()
            local lint = require("lint")

            --------------------------------------------------------
            -- Linters
            --------------------------------------------------------

            lint.linters_by_ft = {

                rust = {

                    "clippy",

                },
                java = {

                    "checkstyle",

                },

                markdown = {

                    "markdownlint",

                },
                sql = {

                    "sqlfluff",

                },

                sh = {

                    "shellcheck",

                },

            }

            --------------------------------------------------------
            -- Auto lint
            --------------------------------------------------------

            local group = vim.api.nvim_create_augroup(
                "lint",
                {
                    clear = true,
                }
            )

            vim.api.nvim_create_autocmd({

                "BufEnter",

                "BufWritePost",

                "InsertLeave",

            }, {

                group = group,

                callback = function()
                    lint.try_lint()
                end,

            })
        end,

    },

}

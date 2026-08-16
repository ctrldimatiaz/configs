return {

    {

        "mason-org/mason.nvim",

        cmd = {

            "Mason",

            "MasonInstall",

            "MasonUpdate",

        },

        build = ":MasonUpdate",

        opts = {

            ui = {

                border = "rounded",

            },

        },

    },

    {

        "mason-org/mason-lspconfig.nvim",

        dependencies = {

            "mason-org/mason.nvim",

        },

        opts = {

            automatic_enable = false,

            ensure_installed = {

                "lua_ls",

                "bashls",

                "jsonls",

                "yamlls",

                "dockerls",

                "lemminx",

            },

        },

    },

}

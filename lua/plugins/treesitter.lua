return {
    {
        "nvim-treesitter/nvim-treesitter",

        build = ":TSUpdate",

        event = {
            "BufReadPost",
            "BufNewFile",
        },

        dependencies = {
            "nvim-treesitter/nvim-treesitter-textobjects",
            "windwp/nvim-ts-autotag",
        },

        opts = {

            ensure_installed = {

                "lua",
                "vim",
                "vimdoc",
                "query",

                "rust",
                "toml",

                "go",
                "gomod",
                "gowork",

                "java",

                "bash",

                "json",
                "yaml",
                "html",
                "css",

                "javascript",
                "typescript",
                "tsx",

                "dockerfile",

                "markdown",
                "markdown_inline",

                "gitignore",
                "gitcommit",

                "xml",
                "regex",

            },

            auto_install = true,

            highlight = {
                enable = true,
            },

            indent = {
                enable = true,
            },

            autotag = {
                enable = true,
            },

        },

        config = function(_, opts)
            require("nvim-treesitter").setup(opts)
        end,
    },
}

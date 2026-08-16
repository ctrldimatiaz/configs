return {

    {

        "navarasu/onedark.nvim",

        lazy = false,

        priority = 1000,

        opts = {

            style = "deep",

            transparent = false,

            ending_tildes = false,

            code_style = {

                comments = "italic",

                keywords = "bold",

                functions = "none",

                strings = "none",

                variables = "none",

            },

            diagnostics = {

                darker = true,

                undercurl = true,

                background = false,

            },

            highlights = {

                ["@string"] = {

                    fg = "#44dd44",

                    bold = true,

                },

                ["@function"] = {

                    fg = "#4fa6ff",

                    italic = true,

                },

                ["@function.builtin"] = {

                    fg = "#6fb6ff",

                },

            },

        },

        config = function(_, opts)
            local onedark = require("onedark")

            onedark.setup(opts)

            onedark.load()
        end,

    },

}

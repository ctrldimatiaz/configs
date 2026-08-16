return {
    {
        "ray-x/go.nvim",

        ft = {
            "go",
            "gomod",
        },

        dependencies = {
            "ray-x/guihua.lua",
        },

        opts = {

            gofmt = "goimports",

            fillstruct = "gopls",

            max_line_len = 120,

            tag_transform = false,

            lsp_inlay_hints = {
                enable = true,
            },

            dap_debug = true,
            dap_debug_gui = false,

            test_runner = "go",

            diagnostic = {
                hdlr = true,
                underline = true,
                virtual_text = true,
            },

        },

        config = function(_, opts)
            require("go").setup(opts)
        end,
    },
}

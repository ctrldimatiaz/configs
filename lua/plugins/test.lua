return {
    {
        "nvim-neotest/neotest",

        dependencies = {
            "nvim-neotest/nvim-nio",
            "nvim-lua/plenary.nvim",
        },

        keys = {

            {
                "<leader>tt",
                function()
                    require("neotest").run.run()
                end,
                desc = "Run nearest test",
            },

            {
                "<leader>tf",
                function()
                    require("neotest").run.run(vim.fn.expand("%"))
                end,
                desc = "Run file",
            },

            {
                "<leader>td",
                function()
                    require("neotest").run.run({
                        strategy = "dap",
                    })
                end,
                desc = "Debug test",
            },

            {
                "<leader>to",
                function()
                    require("neotest").output.open({
                        enter = true,
                    })
                end,
                desc = "Output",
            },

            {
                "<leader>ts",
                function()
                    require("neotest").summary.toggle()
                end,
                desc = "Summary",
            },

        },

        opts = {

            adapters = {
            },

            output = {
                open_on_run = false,
            },

            summary = {
                animated = true,
            },

        },

        config = function(_, opts)
            require("neotest").setup(opts)
        end,

    },
}

return {

    {

        "stevearc/overseer.nvim",

        cmd = {

            "OverseerRun",

            "OverseerToggle",

            "OverseerOpen",

        },

        keys = {

            {

                "<leader>or",

                "<cmd>OverseerRun<CR>",

                desc = "Run Task",

            },

            {

                "<leader>ot",

                "<cmd>OverseerToggle<CR>",

                desc = "Task List",

            },

            {

                "<leader>oo",

                "<cmd>OverseerOpen<CR>",

                desc = "Open Overseer",

            },

            {

                "<leader>oa",

                "<cmd>OverseerQuickAction<CR>",

                desc = "Quick Action",

            },

        },

        opts = {

            strategy = {

                "toggleterm",

                direction = "horizontal",

            },

            task_list = {

                direction = "right",

                min_width = 40,

                max_width = 60,

                default_detail = 1,

                bindings = {

                    ["q"] = "<CMD>close<CR>",

                },

            },

            component_aliases = {

                default = {

                    {

                        "display_duration",

                        detail_level = 2,

                    },

                    "on_output_summarize",

                    "on_exit_set_status",

                    "on_complete_notify",

                    "on_complete_dispose",

                },

            },

        },

        config = function(_, opts)
            local overseer = require("overseer")

            overseer.setup(opts)

            overseer.load_template("builtin")
        end,

    },

}

return {
    {
        "nvim-neo-tree/neo-tree.nvim",
        branch = "v3.x",

        cmd = "Neotree",

        dependencies = {
            "nvim-lua/plenary.nvim",
            "MunifTanjim/nui.nvim",
            "nvim-tree/nvim-web-devicons",
        },

        keys = {

            {
                "<C-n>",
                "<cmd>Neotree toggle filesystem left<CR>",
                desc = "Explorer",
            },

            {
                "<leader>e",
                "<cmd>Neotree focus filesystem left<CR>",
                desc = "Explorer Focus",
            },

            {
                "<leader>be",
                "<cmd>Neotree buffers toggle right<CR>",
                desc = "Buffers",
            },

            {
                "<leader>ge",
                "<cmd>Neotree git_status float<CR>",
                desc = "Git Explorer",
            },

        },

        opts = {

            close_if_last_window = true,

            popup_border_style = "rounded",

            enable_git_status = true,

            enable_diagnostics = true,

            sort_case_insensitive = true,

            use_popups_for_input = true,

            filesystem = {

                hijack_netrw_behavior = "open_default",

                follow_current_file = {
                    enabled = true,
                    leave_dirs_open = false,
                },

                use_libuv_file_watcher = true,

                filtered_items = {

                    visible = false,

                    hide_dotfiles = false,

                    hide_gitignored = false,

                },

            },

            window = {

                position = "left",

                width = 34,

                mappings = {
                    ["a"] = "add",
                    ["d"] = "delete",
                    ["r"] = "rename",
                    ["y"] = "copy_to_clipboard",
                    ["x"] = "cut_to_clipboard",
                    ["p"] = "paste_from_clipboard",
                    ["R"] = "refresh",
                    ["l"] = "open",

                    ["h"] = "close_node",

                    ["<CR>"] = "open",

                    ["o"] = "open",

                    ["P"] = { "toggle_preview", config = { use_float = true } },

                },

            },

        },

    },

}

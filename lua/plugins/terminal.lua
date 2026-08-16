return {

    ------------------------------------------------------------------
    -- ToggleTerm
    ------------------------------------------------------------------

    {

        "akinsho/toggleterm.nvim",

        version = "*",

        cmd = {

            "ToggleTerm",

        },

        keys = {

            {

                "<leader>Tt",

                "<cmd>ToggleTerm direction=float<CR>",

                desc = "Floating Terminal",

            },

            {

                "<leader>Th",

                "<cmd>ToggleTerm direction=horizontal<CR>",

                desc = "Horizontal Terminal",

            },

            {

                "<leader>Tv",

                "<cmd>ToggleTerm direction=vertical<CR>",

                desc = "Vertical Terminal",

            },

        },

        opts = {

            size = function(term)
                if term.direction == "horizontal" then
                    return 15
                elseif term.direction == "vertical" then
                    return math.floor(vim.o.columns * 0.40)
                end
            end,

            open_mapping = [[<C-\>]],

            hide_numbers = true,

            shade_filetypes = {},

            shade_terminals = true,

            start_in_insert = true,

            insert_mappings = true,

            terminal_mappings = true,

            persist_size = true,

            persist_mode = true,

            close_on_exit = true,

            shell = vim.o.shell,

            autochdir = false,

            direction = "float",

            float_opts = {

                border = "rounded",

                winblend = 0,

            },

            winbar = {

                enabled = false,

            },

        },

    },

    ------------------------------------------------------------------
    -- LazyGit
    ------------------------------------------------------------------

    {

        "kdheepak/lazygit.nvim",

        cmd = {

            "LazyGit",

        },

        dependencies = {

            "nvim-lua/plenary.nvim",

        },

        keys = {

            {

                "<leader>gg",

                "<cmd>LazyGit<CR>",

                desc = "LazyGit",

            },

        },

    },

}

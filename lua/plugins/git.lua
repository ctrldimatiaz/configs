return {

    ------------------------------------------------------------------
    -- Gitsigns
    ------------------------------------------------------------------

    {

        "lewis6991/gitsigns.nvim",

        event = {
            "BufReadPre",
            "BufNewFile",
        },

        opts = {

            signs = {

                add = {
                    text = "│",
                },

                change = {
                    text = "│",
                },

                delete = {
                    text = "_",
                },

                topdelete = {
                    text = "‾",
                },

                changedelete = {
                    text = "~",
                },

                untracked = {
                    text = "┆",
                },

            },

            signcolumn = true,

            current_line_blame = true,

            current_line_blame_opts = {

                delay = 500,

                virt_text_pos = "eol",

            },

            preview_config = {

                border = "rounded",

            },

        },

        config = function(_, opts)
            local gs = require("gitsigns")

            gs.setup(opts)

            local map = vim.keymap.set

            ----------------------------------------------------------
            -- Navigation
            ----------------------------------------------------------

            map("n", "]h", gs.next_hunk, {
                desc = "Next Hunk",
            })

            map("n", "[h", gs.prev_hunk, {
                desc = "Prev Hunk",
            })

            ----------------------------------------------------------
            -- Hunks
            ----------------------------------------------------------

            map("n", "<leader>hs", gs.stage_hunk, {
                desc = "Stage Hunk",
            })

            map("n", "<leader>hr", gs.reset_hunk, {
                desc = "Reset Hunk",
            })

            map("n", "<leader>hS", gs.stage_buffer, {
                desc = "Stage Buffer",
            })

            map("n", "<leader>hu", gs.undo_stage_hunk, {
                desc = "Undo Stage",
            })

            map("n", "<leader>hp", gs.preview_hunk, {
                desc = "Preview Hunk",
            })

            ----------------------------------------------------------
            -- Blame
            ----------------------------------------------------------

            map("n", "<leader>hb", function()
                gs.blame_line({ full = true })
            end, {
                desc = "Blame Line",
            })

            map("n", "<leader>ht", gs.toggle_current_line_blame, {
                desc = "Toggle Blame",
            })

            ----------------------------------------------------------
            -- Diff
            ----------------------------------------------------------

            map("n", "<leader>hd", gs.diffthis, {
                desc = "Diff",
            })

            map("n", "<leader>hD", function()
                gs.diffthis("~")
            end, {
                desc = "Diff HEAD~",
            })

            ----------------------------------------------------------
            -- Deleted
            ----------------------------------------------------------

            map("n", "<leader>hx", gs.toggle_deleted, {
                desc = "Toggle Deleted",
            })
        end,

    },

}

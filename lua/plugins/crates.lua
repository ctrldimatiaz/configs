return {
    {
        "saecki/crates.nvim",

        ft = {
            "toml",
        },

        dependencies = {
            "nvim-lua/plenary.nvim",
        },

        opts = {

            completion = {
                blink = {
                    enabled = true,
                },
            },

            popup = {

                autofocus = true,

                border = "rounded",

            },

            null_ls = {
                enabled = false,
            },

        },

        config = function(_, opts)

            require("crates").setup(opts)

            local crates = require("crates")

            local map = vim.keymap.set

            map("n","<leader>rc",crates.show_crate_popup,
                { desc="Crate Info" })

            map("n","<leader>rv",crates.show_versions_popup,
                { desc="Versions" })

            map("n","<leader>rf",crates.show_features_popup,
                { desc="Features" })

            map("n","<leader>ru",crates.update_crate,
                { desc="Update Crate" })

            map("n","<leader>rU",crates.upgrade_all_crates,
                { desc="Upgrade All Crates" })

        end,

    },

}

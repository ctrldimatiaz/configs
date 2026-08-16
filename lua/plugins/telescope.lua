return {
    {
        "nvim-telescope/telescope.nvim",

        cmd = "Telescope",

        dependencies = {

            "nvim-lua/plenary.nvim",

            {
                "nvim-telescope/telescope-fzf-native.nvim",

                build = "make",

                cond = function()
                    return vim.fn.executable("make") == 1
                end,
            },

        },

        keys = {

            {
                "<leader>ff",
                function()
                    require("telescope.builtin").find_files({
                        hidden = true,
                    })
                end,
                desc = "Find Files",
            },

            {
                "<leader>fg",
                function()
                    require("telescope.builtin").live_grep()
                end,
                desc = "Live Grep",
            },

            {
                "<leader>fG",
                function()
                    require("telescope.builtin").grep_string()
                end,
                desc = "Grep Word",
            },

            {
                "<leader>fb",
                function()
                    require("telescope.builtin").buffers()
                end,
                desc = "Buffers",
            },

            {
                "<leader>fh",
                function()
                    require("telescope.builtin").help_tags()
                end,
                desc = "Help",
            },

            {
                "<leader>fr",
                function()
                    require("telescope.builtin").oldfiles()
                end,
                desc = "Recent Files",
            },

            {
                "<leader>fR",
                function()
                    require("telescope.builtin").resume()
                end,
                desc = "Resume",
            },

            {
                "<leader>fc",
                function()
                    require("telescope.builtin").commands()
                end,
                desc = "Commands",
            },

            {
                "<leader>fk",
                function()
                    require("telescope.builtin").keymaps()
                end,
                desc = "Keymaps",
            },

            {
                "<leader>fs",
                function()
                    require("telescope.builtin").lsp_document_symbols()
                end,
                desc = "Document Symbols",
            },

            {
                "<leader>fw",
                function()
                    require("telescope.builtin").lsp_workspace_symbols()
                end,
                desc = "Workspace Symbols",
            },

            {
                "<leader>fi",
                function()
                    require("telescope.builtin").lsp_implementations()
                end,
                desc = "Implementations",
            },

            {
                "<leader>f/",
                function()
                    require("telescope.builtin").lsp_references()
                end,
                desc = "References",
            },

            {
                "<leader>fd",
                function()
                    require("telescope.builtin").diagnostics()
                end,
                desc = "Diagnostics",
            },

            {
                "<leader>gc",
                function()
                    require("telescope.builtin").git_commits()
                end,
                desc = "Git Commits",
            },

            {
                "<leader>gb",
                function()
                    require("telescope.builtin").git_branches()
                end,
                desc = "Git Branches",
            },

            {
                "<leader>gs",
                function()
                    require("telescope.builtin").git_status()
                end,
                desc = "Git Status",
            },

        },

        opts = {

            defaults = {

                prompt_prefix = "󰍉 ",

                selection_caret = "➜ ",

                sorting_strategy = "ascending",

                selection_strategy = "reset",

                path_display = {
                    "truncate",
                },

                layout_config = {

                    horizontal = {

                        prompt_position = "top",

                        preview_width = 0.60,

                    },

                    width = 0.95,

                    height = 0.90,

                },

                file_ignore_patterns = {

                    "^.git/",

                    "node_modules",

                    "target",

                    "%.lock",

                },

                mappings = {

                    i = {

                        ["<Esc>"] = require("telescope.actions").close,

                    },

                },

            },

            pickers = {

                find_files = {

                    hidden = true,

                },

                buffers = {

                    sort_lastused = true,

                },

            },

            extensions = {

                fzf = {

                    fuzzy = true,

                    override_generic_sorter = true,

                    override_file_sorter = true,

                    case_mode = "smart_case",

                },

            },

        },

        config = function(_, opts)
            local telescope = require("telescope")

            telescope.setup(opts)

            pcall(function()
                telescope.load_extension("fzf")
            end)
        end,

    },

}

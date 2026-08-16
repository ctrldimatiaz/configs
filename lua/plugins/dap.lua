return {

    {
        "mfussenegger/nvim-dap",

        dependencies = {

            "rcarriga/nvim-dap-ui",

            "theHamsta/nvim-dap-virtual-text",

            "leoluz/nvim-dap-go",

        },

        config = function()
            local dap = require("dap")
            local dapui = require("dapui")

            --------------------------------------------------
            -- UI
            --------------------------------------------------

            dapui.setup()

            require("nvim-dap-virtual-text").setup()

            --------------------------------------------------
            -- Go
            --------------------------------------------------

            require("dap-go").setup()

            --------------------------------------------------
            -- Rust
            --------------------------------------------------

            local mason = vim.fn.stdpath("data") .. "/mason/packages/codelldb"

            local codelldb = mason .. "/extension/adapter/codelldb"

            local liblldb = mason .. "/extension/lldb/lib/liblldb.so"

            if vim.fn.filereadable(codelldb) == 1 then
                dap.adapters.codelldb = {

                    type = "server",

                    port = "${port}",

                    executable = {

                        command = codelldb,

                        args = {

                            "--port",

                            "${port}",

                        },

                    },

                }

                dap.configurations.rust = {

                    {

                        name = "Launch",

                        type = "codelldb",

                        request = "launch",

                        program = function()
                            return vim.fn.input(

                                "Executable: ",

                                vim.fn.getcwd() .. "/target/debug/",

                                "file"

                            )
                        end,

                        cwd = "${workspaceFolder}",

                        stopOnEntry = false,

                    },

                }
            end

            --------------------------------------------------
            -- Listeners
            --------------------------------------------------

            dap.listeners.before.attach.dapui_config = function()
                dapui.open()
            end

            dap.listeners.before.launch.dapui_config = function()
                dapui.open()
            end

            dap.listeners.before.event_terminated.dapui_config = function()
                dapui.close()
            end

            dap.listeners.before.event_exited.dapui_config = function()
                dapui.close()
            end

            --------------------------------------------------
            -- Keymaps
            --------------------------------------------------

            local map = vim.keymap.set

            map("n", "<F5>", dap.continue)

            map("n", "<F10>", dap.step_over)

            map("n", "<F11>", dap.step_into)

            map("n", "<F12>", dap.step_out)

            map("n", "<Leader>b", dap.toggle_breakpoint)

            map("n", "<Leader>B", function()
                dap.set_breakpoint(vim.fn.input("Breakpoint condition: "))
            end)

            map("n", "<Leader>dr", dap.repl.open)

            map("n", "<Leader>du", dapui.toggle)
        end,

    },

}

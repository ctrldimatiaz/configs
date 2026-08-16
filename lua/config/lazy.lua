local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"

if not vim.uv.fs_stat(lazypath) then
    vim.fn.system({
        "git",
        "clone",
        "--filter=blob:none",
        "https://github.com/folke/lazy.nvim.git",
        "--branch=stable",
        lazypath,
    })
end

vim.opt.rtp:prepend(lazypath)

require("lazy").setup({

    spec = {
        { import = "plugins" },
    },

    defaults = {

        lazy = true,

    },

    checker = {

        enabled = true,

    },

    change_detection = {

        enabled = true,

        notify = false,

    },

    performance = {

        cache = {

            enabled = true,

        },

        rtp = {

            disabled_plugins = {

                "gzip",

                "matchit",

                "matchparen",

                "netrwPlugin",

                "tarPlugin",

                "tohtml",

                "tutor",

                "zipPlugin",

                "rplugin",

                "spellfile",

            },

        },

    },

})

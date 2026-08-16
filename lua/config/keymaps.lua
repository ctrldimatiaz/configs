local map = vim.keymap.set

--------------------------------------------------
-- Save
--------------------------------------------------

map("n", "<C-s>", "<cmd>w<CR>", { desc = "Save" })

--------------------------------------------------
-- Quit
--------------------------------------------------

map("n", "<leader>q", "<cmd>qa<CR>", { desc = "Quit All" })

--------------------------------------------------
-- Clear search
--------------------------------------------------

map("n", "<Esc>", "<cmd>noh<CR>", { desc = "Clear Search" })

--------------------------------------------------
-- Better splits
--------------------------------------------------

map("n", "<C-h>", "<C-w>h", { desc = "Left Window" })
map("n", "<C-j>", "<C-w>j", { desc = "Lower Window" })
map("n", "<C-k>", "<C-w>k", { desc = "Upper Window" })
map("n", "<C-l>", "<C-w>l", { desc = "Right Window" })

--------------------------------------------------
-- Resize
--------------------------------------------------

map("n", "<C-Up>", "<cmd>resize -2<CR>", { desc = "Resize Up" })
map("n", "<C-Down>", "<cmd>resize +2<CR>", { desc = "Resize Down" })

map("n", "<C-Left>", "<cmd>vertical resize -2<CR>", { desc = "Resize Left" })
map("n", "<C-Right>", "<cmd>vertical resize +2<CR>", { desc = "Resize Right" })

--------------------------------------------------
-- Buffers
--------------------------------------------------

map("n", "<S-l>", "<cmd>bnext<CR>", { desc = "Next Buffer" })
map("n", "<S-h>", "<cmd>bprevious<CR>", { desc = "Previous Buffer" })
map("n", "<S-d>", function() Snacks.bufdelete() end, { desc = "Close Buffer" })
--------------------------------------------------
-- Window
--------------------------------------------------

map("n", "<leader>wh", "<C-w>h", { desc = "Left Window" })
map("n", "<leader>wj", "<C-w>j", { desc = "Lower Window" })
map("n", "<leader>wk", "<C-w>k", { desc = "Upper Window" })
map("n", "<leader>wl", "<C-w>l", { desc = "Right Window" })

--------------------------------------------------
-- Diagnostics
--------------------------------------------------

map("n", "<leader>xx", vim.diagnostic.setloclist, { desc = "Diagnostics" })

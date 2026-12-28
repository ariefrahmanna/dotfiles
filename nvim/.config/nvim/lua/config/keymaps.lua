-- Diagnostic keymaps
vim.keymap.set("n", "<leader>q", vim.diagnostic.setloclist, { desc = "Open diagnostic [Q]uickfix list" })

-- Exit terminal mode in the builtin terminal
vim.keymap.set("t", "<Esc><Esc>", "<C-\\><C-n>", { desc = "Exit terminal mode" })

-- Delete single character without copying
vim.keymap.set("n", "x", '"_x')

-- Keep last yanked when pasting
vim.keymap.set("v", "p", '"_dP')

-- Open a new tab
vim.keymap.set("n", "<C-n>", "<cmd>tabnew<CR>")

-- Tabs (for the plugin barbar.nvim)
-- vim.keymap.set("n", "<Tab>", "<Cmd>BufferNext<CR>")
-- vim.keymap.set("n", "<S-Tab>", "<Cmd>BufferPrevious<CR>")
-- vim.keymap.set("n", "<A-c>", "<Cmd>BufferClose<CR>")

-- Tabs (for the plugin bufferline.nvim)
vim.keymap.set("n", "<Tab>", "<Cmd>BufferLineCycleNext<CR>")
vim.keymap.set("n", "<S-Tab>", "<Cmd>BufferLineCyclePrev<CR>")
vim.keymap.set("n", "<A-c>", "<Cmd>bdelete<CR>")

-- Close notification (for the plugin noice.nvim)
vim.keymap.set("n", "<Esc>", "<Cmd>Noice dismiss<CR>")

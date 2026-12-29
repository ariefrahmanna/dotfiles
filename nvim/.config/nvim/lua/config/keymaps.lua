-- Exit terminal mode in the builtin terminal
vim.keymap.set("t", "<Esc><Esc>", "<C-\\><C-n>", { desc = "Exit terminal mode" })

-- Delete single character without copying
vim.keymap.set("n", "x", '"_x')

-- Keep last yanked when pasting
vim.keymap.set("v", "p", '"_dP')

-- Open a new tab
vim.keymap.set("n", "<C-n>", "<cmd>tabnew<CR>")

-- Indent/outdent and reselect
vim.keymap.set("v", "<Tab>", ">gv")
vim.keymap.set("v", "<S-Tab>", "<gv")

-- Delete overlapping keymap
vim.keymap.del('n', 'gc')

-- Tabs (for the plugin bufferline.nvim)
vim.keymap.set("n", "<Tab>", "<Cmd>BufferLineCycleNext<CR>")
vim.keymap.set("n", "<S-Tab>", "<Cmd>BufferLineCyclePrev<CR>")
vim.keymap.set("n", "<A-c>", "<Cmd>bdelete<CR>")

-- Close notification (for the plugin noice.nvim)
vim.keymap.set("n", "<Esc>", "<Cmd>Noice dismiss<CR>")

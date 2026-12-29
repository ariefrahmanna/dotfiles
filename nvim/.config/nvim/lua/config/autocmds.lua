-- Highlight when yanking (copying) text
vim.api.nvim_create_autocmd('TextYankPost', {
  desc = 'Highlight when yanking (copying) text',
  group = vim.api.nvim_create_augroup('highlight-yank', { clear = true }),
  callback = function()
    vim.hl.on_yank()
  end,
})

-- Render markdown file
vim.api.nvim_create_autocmd('FileType', {
  pattern = 'markdown',
  callback = function(args)
    vim.treesitter.start(args.buf)
  end,
})

-- Toggle explorer on startup
-- vim.api.nvim_create_autocmd("VimEnter", {
--   callback = function()
--     Snacks.explorer({ enter = false })
--   end,
-- })

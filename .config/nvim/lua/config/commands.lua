vim.api.nvim_create_user_command('E', 'Explore <args>', {
  nargs = '*',
  bang = true,
  desc = 'Open file explorer',
})

vim.api.nvim_create_user_command("CharCounter", function(opts)
  local first = vim.fn.getpos("'<")
  local last = vim.fn.getpos("'>")
  local lines
  if opts.range == 2 and first[2] == opts.line1 and last[2] == opts.line2 then
    lines = vim.fn.getregion(first, last, {
      type = vim.fn.visualmode(),
      exclusive = vim.o.selection == "exclusive",
    })
  else
    lines = vim.api.nvim_buf_get_lines(0, opts.line1 - 1, opts.line2, false)
  end
  local count = vim.fn.strchars(table.concat(lines))
  vim.notify(tostring(count), vim.log.levels.INFO, { title = "Selected Chars Count" })
end, {
  range = 2,
} )

vim.api.nvim_create_user_command("PutMessage", "put =execute('messages')", {})


return {
  'sindrets/diffview.nvim',
  cmd = {
    "DiffviewOpen",
    "DiffviewClose",
    "DiffviewFileHistory",
    "DiffviewFocusFiles",
    "DiffviewToggleFiles",
    "DiffviewRefresh",
    "DiffviewLog",
  },
  init = function()
    vim.cmd("command! ReviewOpen DiffviewOpen")
    vim.cmd("command! ReviewClose DiffviewClose")
  end,
}

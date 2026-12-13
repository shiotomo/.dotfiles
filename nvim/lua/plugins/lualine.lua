return {
  "nvim-lualine/lualine.nvim",
  dependencies = { 'nvim-tree/nvim-web-devicons' },
  lazy = true,
  event = "UIEnter",
  config = function()
    local function selectionCount()
      local mode = vim.fn.mode()
      if mode ~= "v" and mode ~= "V" and mode ~= "\22" then
        return ""
      end
      local lines = vim.fn.getregion(vim.fn.getpos("v"), vim.fn.getpos("."), {
        type = mode,
        exclusive = vim.o.selection == "exclusive",
      })
      return ("%d lines, %d characters"):format(#lines, vim.fn.strchars(table.concat(lines)))
    end
    require('lualine').setup {
      options = {
        icons_enabled = true,
        theme = 'ayu',
        component_separators = { left = '', right = '' },
        section_separators = { left = '', right = '' },
        disabled_filetypes = {
          statusline = {},
          winbar = {},
        },
        ignore_focus = {},
        always_divide_middle = true,
        globalstatus = false,
        refresh = {
          statusline = 1000,
          tabline = 1000,
          winbar = 1000,
        }
      },
      sections = {
        lualine_a = { 'mode' },
        lualine_b = {
          'branch',
          'diff',
          {
            'diagnostics',
            sources = {
              'nvim_lsp'
            },
            symbols = {
              error = "❌ ", -- クロスマーク
              warn  = "⚠️ ", -- 警告
              info  = "ℹ️ ", -- 情報
              hint  = "💡 ", -- アイデア
            }
          }
        },
        lualine_x = {
          {'searchcount'},
          {selectionCount},
        },
        lualine_y = {
          "encoding",         -- UTF-8 など
          "fileformat",       -- unix / dos / mac
          "filetype",         -- ← これが現在のファイルタイプ
        },
        lualine_z = { 'location' }
      },
      tabline = {},
      winbar = {},
      inactive_winbar = {},
      extensions = {}
    }
  end,
}

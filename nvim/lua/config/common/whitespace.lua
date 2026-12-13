-- =========================
-- Trailing SPACE only (no tab)
-- =========================

local group = vim.api.nvim_create_augroup("TrailingSpace", { clear = true })

-- ハイライト定義
vim.api.nvim_set_hl(0, "TrailingSpace", {
  bg = "#dfc898", -- 好きな色に変更OK
})

local function update_trailing_space(visible)
  local found = false
  for _, match in ipairs(vim.fn.getmatches()) do
    if match.group == "TrailingSpace" then
      if not visible or found then
        vim.fn.matchdelete(match.id)
      else
        found = true
      end
    end
  end

  if visible and not found then
    vim.fn.matchadd("TrailingSpace", [[ \+$]])
  end
end

-- イベント登録
vim.api.nvim_create_autocmd({ "WinEnter", "InsertLeave" }, {
  group = group,
  callback = function()
    update_trailing_space(true)
  end,
})

vim.api.nvim_create_autocmd("InsertEnter", {
  group = group,
  callback = function()
    update_trailing_space(false)
  end,
})

update_trailing_space(true)

-- =========================
-- 保存時にスペースだけ削除
-- =========================
-- vim.api.nvim_create_autocmd("BufWritePre", {
--   group = group,
--   callback = function()
--     -- カーソル位置保持
--     local save = vim.fn.winsaveview()
--
--     -- スペースのみ削除（タブは残す）
--     vim.cmd([[%s/ \+$//e]])
--
--     -- カーソル復元
--     vim.fn.winrestview(save)
--   end,
-- })

-- =====================================
-- :FixWhiteSpace
-- ・行末の「スペースのみ」を削除（タブは残す）
-- ・カーソル位置 / view を維持
-- ・silent & エラー抑制
-- =====================================
vim.api.nvim_create_user_command("FixWhiteSpace", function(opts)
  -- カーソル位置・スクロール状態を保存
  local view = vim.fn.winsaveview()

  -- 範囲指定対応（visualや:10,20FixWhiteSpace）
  local range = ""
  if opts.range > 0 then
    range = string.format("%d,%d", opts.line1, opts.line2)
  else
    range = "%"
  end

  -- スペースのみ削除（タブは残す）
  vim.cmd(string.format([[%s s/ \+$//e]], range))

  -- view復元
  vim.fn.winrestview(view)
end, {
  range = true,
})

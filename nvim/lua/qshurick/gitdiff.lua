-- preview git diff in a tab

-- show the git diff in a new tab
local function see_diff()
  local file = vim.api.nvim_buf_get_name(0)
  local previous_version = vim.system(
    { "git", "show", "HEAD:./" .. vim.fs.basename(file) },
    { cwd = vim.fs.dirname(file), text = true }
  ):wait()
  if previous_version.code ~= 0 then
    vim.notify(previous_version.stderr, vim.log.levels.ERROR)
    return
  end
  local current_filetype = vim.bo.filetype
  vim.cmd("tab split")
  local workinkg_window = vim.api.nvim_get_current_win()
  local buffer = vim.api.nvim_create_buf(false, true)
  vim.api.nvim_buf_set_lines(buffer, 0, -1, false, vim.split(previous_version.stdout, "\n", { trimempty = true }))
  vim.bo[buffer].bufhidden = "wipe"
  vim.bo[buffer].filetype = current_filetype
  local head_window = vim.api.nvim_open_win(buffer, false, { split = "right", win = workinkg_window})
  for _, window in ipairs({ workinkg_window, head_window }) do
    vim.api.nvim_win_call(window, vim.cmd.diffthis)
  end
end

-- toggle folds (mostly in the git diff view)
local function toggle_diff_fold()
  local is_expanded = vim.tbl_contains(vim.opt.diffopt:get(), "context:999999")
  local items = vim.iter(vim.opt.diffopt:get())
    :filter(function(item) return not vim.startswith(item, "context:") end)
    :totable()
  if is_expanded then
    table.insert(items, "context:6")
  else
    table.insert(items, "context:999999")
  end
  vim.opt.diffopt = items
end

-- setup the key mapping for the diff in tab feature
vim.keymap.set("n", "<Leader>ts", see_diff, { desc = "Open the tab with the git diff for the current file" })
vim.keymap.set("n", "<Leader>tc", function() vim.cmd.tabclose() end, { desc = "Close tab (paired with ts/tz)" })
vim.keymap.set("n", "<Leader>tz", toggle_diff_fold, { desc = "Toggle the diff folds" })


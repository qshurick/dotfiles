-- jump between few places in the code
local function jump()
    local row, col = unpack(vim.api.nvim_buf_get_mark(0, "a"))
    if row == 0 and col == 0 then
      row, col = unpack(vim.api.nvim_win_get_cursor(0))
      vim.api.nvim_buf_set_mark(0, "a", row, col, {})
    else
      vim.cmd("normal! m'") 
      vim.api.nvim_win_set_cursor(0, { row, col })
      vim.api.nvim_buf_del_mark(0, "a")
    end
  end

vim.keymap.set("n", "nn", jump, { desc = "Remember a place and jump back to it once" })
vim.keymap.set("i", "<C-H>", jump, { desc = "Remember a place and jump back to it once" })


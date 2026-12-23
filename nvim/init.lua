vim.opt.encoding = "utf-8"

local group = vim.api.nvim_create_augroup("qshurick", { clear = true })

-- style

vim.opt.background = "dark"
vim.cmd.colorscheme("everforest")

-- easy navigation
vim.opt.number = true
vim.opt.relativenumber = true

-- show invisible characters
vim.opt.showbreak = "↪ "
vim.opt.list = true
vim.opt.listchars = {
  space    = "·",
  eol      = "¬",
  tab      = "→ ",
  extends  = "›",
  precedes = "‹"
}

-- setup indentation
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.softtabstop = 4
vim.opt.smarttab = true
vim.opt.expandtab = true
vim.opt.autoindent = true

-- START: autocomplete

-- search done into subfolders
-- provides tab-completion for all file-related tasks
vim.opt.path:append("**")

-- display all matching files when we tab complete
vim.opt.wildmenu = true

-- END: autocomplete

-- status line
vim.opt.laststatus = 2
local current_status_line = vim.api.nvim_get_hl(0, { name = "StatusLine" })
vim.api.nvim_set_hl(
  0,
  "StatusLine",
  vim.tbl_extend("force", current_status_line, {
    fg      = "Cyan",
    ctermfg = 81,
    bold    = true,
    cterm   = { bold = true },
  })
)
vim.opt.statusline = "%<%f %h%m%r%=%-14.(%l,%c%V%) %P"

-- window management
vim.opt.splitbelow = true
vim.opt.splitright = true

vim.keymap.set("n", "<C-J>", "<C-W><C-J>")
vim.keymap.set("n", "<C-K>", "<C-W><C-K>")
vim.keymap.set("n", "<C-H>", "<C-W><C-H>")
vim.keymap.set("n", "<C-L>", "<C-W><C-L>")

-- copy current filename
vim.keymap.set("n", "<C-C>", function()
  local path = vim.fn.expand("%:p")
  vim.fn.setreg('"', path)
  vim.notify("Copied: " .. path)
end, { desc = "Copy current file full path" })

-- start replacing current selection
vim.keymap.set("x", "r", "*:%s//", { remap = true, desc = "Replace selection in file" })

-- select search
-- when searching with `/` it highlights all entries and allows the navigations
-- with C-G and C-T
vim.opt.hlsearch = false
vim.api.nvim_create_autocmd("CmdlineEnter", {
  group = group,
  pattern = { "/", "\\?" },
  callback = function() vim.opt.hlsearch = true end,
})
vim.api.nvim_create_autocmd("CmdlineLeave", {
  group = group,
  pattern = { "/", "\\?" },
  callback = function() vim.opt.hlsearch = false end,
})

-- autoclose braces
vim.keymap.set("i", "{", "{}<Left>")
vim.keymap.set("i", "{<CR>", "{<CR>}<Esc>O<TAB>")

-- custom tabs
vim.api.nvim_create_autocmd("FileType", {
  pattern = { "lua", "c" },
  callback = function()
    vim.opt_local.shiftwidth = 2
    vim.opt_local.softtabstop = 2
    vim.opt_local.tabstop = 2
  end,
})

-- preview git diff in a tab
local function see_diff()
  vim.cmd("tab split")
  local current_file = vim.fn.expand("%")
  local current_filetype = vim.bo.filetype
  vim.cmd("vert new")
  vim.bo.buftype = "nofile"
  vim.bo.bufhidden = "wipe"
  vim.bo.filetype = current_filetype
  vim.cmd("read !git show HEAD: " .. vim.fn.shellescape("./" .. current_file))
  vim.cmd("0d_")
  vim.cmd("diffthis")
  vim.cmd("wincmd p")
  vim.cmd("diffthis")
end
vim.keymap.set("n", "<Leader>ts", see_diff, { desc = "Open the tab with the git diff for the current file" })
vim.keymap.set("n", "<Leader>tc", function() vim.cmd("tabclose") end, { desc = "Close tab (paired with ts/tz)" })
local function toggle_diff_fold()
  local diffopt = vim.opt.diffopt:get()
  local is_expanded = vim.tbl_contains(diffopt, "context:999999")
  local items = {}
  for _,pair in ipairs(diffopt)
  do
    if not vim.startswith(pair, "context:") then
      table.insert(items, pair)
    end
  end
  if is_expanded then
    table.insert(items, "context:6")
  else
    table.insert(items, "context:999999")
  end
  vim.opt.diffopt = table.concat(items, ",")
end
vim.keymap.set("n", "<Leader>tz", toggle_diff_fold, { desc = "Toggle the diff folds" })


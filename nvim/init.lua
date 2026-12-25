vim.opt.encoding = "utf-8"

vim.pack.add({
  "https://github.com/aklt/plantuml-syntax",
  "https://github.com/sainnhe/everforest",
})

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

-- custom tabs
vim.api.nvim_create_autocmd("FileType", {
  group = group,
  pattern = { "lua", "c" },
  callback = function()
    vim.opt_local.shiftwidth = 2
    vim.opt_local.softtabstop = 2
    vim.opt_local.tabstop = 2
  end,
})



-- ============================================================
-- ============================================================
--
-- Auto complete
--
-- ============================================================
-- ============================================================
-- search done into subfolders
-- provides tab-completion for all file-related tasks
vim.opt.path:append("**")

-- display all matching files when we tab complete
vim.opt.wildmenu = true



-- ============================================================
-- ============================================================
--
-- Improve text editing
--
-- Collection of functions and mapping to speed up often used
-- combination during the editing
--
-- ============================================================
-- ============================================================

-- reformat to specified width
local function reformat_to_set_width()
  local width = vim.fn.input("width: ")
  local current_width = vim.bo.textwidth
  vim.bo.textwidth = tonumber(width)
  vim.cmd("normal! gq")
  vim.bo.textwidth = current_width
end

vim.keymap.set("x", "<Leader>q", reformat_to_set_width)

-- autoclose braces
vim.keymap.set("i", "{", "{}<Left>")
vim.keymap.set("i", "{<CR>", "{<CR>}<Esc>O<TAB>")

-- start replacing current selection
vim.keymap.set("x", "r", "*:%s/<C-R>///g<LEFT><LEFT>", { remap = true, desc = "Replace selection in file" })



-- ============================================================
-- ============================================================
--
-- Import the custom configuration
--
-- ============================================================
-- ============================================================

require("qshurick.gitdiff")
require("qshurick.jumps")

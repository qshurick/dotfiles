set encoding=utf-8
syntax on
colorscheme everforest
set background=dark


" nice looking stuff
set showbreak=↪\
set listchars=space:·,eol:¬,tab:→\ ,extends:›,precedes:‹
set list

" easy navigation
set number
set relativenumber

" default indentation
set tabstop=4
set shiftwidth=4
set softtabstop=4
set smarttab
set expandtab
set autoindent

autocmd FileType c setlocal shiftwidth=2 softtabstop=2

" bracing
inoremap {	{}<Left>
inoremap {<CR>  {<CR>}<Esc>O

" search done into subfolders
" provides tab-completion for all file-related tasks
set path+=**

" display all matching files when we tab complete
set wildmenu

" nnoremap ,php :-1read ~/.vim/.class_teamplate.php<CR>4j2wviw

set statusline=%<%f\ %h%m%r%=%-14.(%l,%c%V%)\ %P
set laststatus=2
hi StatusLine term=bold ctermfg=81 guifg=Cyan
" hi StatusLine ctermbg=Blue ctermfg=Yellow

" splits
set splitbelow
set splitright

nnoremap <C-J> <C-W><C-J>
nnoremap <C-K> <C-W><C-K>
nnoremap <C-H> <C-W><C-H>
nnoremap <C-L> <C-W><C-L>

" copy current file name
map <C-C> :let @" = expand("%:p")<CR>

" select search
" use CTRL~G CTRL~T to navigate through search result
set is
augroup vimrc-incsearch-highlight
  autocmd!
  autocmd CmdlineEnter /,\? :set hlsearch
  autocmd CmdlineLeave /,\? :set nohlsearch
augroup END

" Helper function to work with GIT
" quick review of the changes
"
" gt gT: switch between tabs
" [c ]c: navigate between changes
" <Lead>ts - show tab with git diff for the current file
" <Lead>tc - close tab
" <Lead>tz - toggle diff folds (to see whole file vs only changes)

" Open new tab with the git diff of the current file
function! s:SeeDiff()
    tab split
    let l:current_file = expand('%')
    let l:current_syntax = &syntax
    vert new
    set buftype=nofile
    let &l:syntax=l:current_syntax
    execute 'read !git show HEAD:' . shellescape(l:current_file)
    0d_
    diffthis
    wincmd p
    diffthis
endfunction
nnoremap <silent> <Leader>ts :call <SID>SeeDiff()<CR>

" close current tab
nnoremap <silent> <Leader>tc :tabclose<CR>

" Toggle the diff folding
function! s:ToggleDiffFold()
    let l:current_context = matchstr(&diffopt, 'context:\zs\d\+')
    let l:items = split(&diffopt, ',')
    call filter(l:items, 'v:val !~# "^context:"')
    if l:current_context == 999999
        call add(l:items, 'context:6')
    else
        call add(l:items, 'context:' . 999999)
    endif
    let &diffopt = join(l:items, ',')
endfunction
nnoremap <silent> <Leader>tz :call <SID>ToggleDiffFold()<CR>


syntax on

let mapleader=" "
set tabstop=2
set shiftwidth=2
set expandtab
set ai
set si
" set number
set hlsearch
set ruler
set undodir=$HOME/.vim/undodir/
set dir=$HOME/.vim/tmp/
set background=light
" set rnu
" set nu
set incsearch

nnoremap <leader>y "+y$
vnoremap <leader>y "+y
vnoremap <leader>p "+P
cnoremap  <C-a> <home>
cnoremap  <C-e> <end>
inoremap  <C-a> <home>
inoremap  <C-e> <end>

highlight Comment guifg=red ctermfg=red
" highlight Normal guifg=white guibg=#1d1d1d ctermbg=black ctermfg=white

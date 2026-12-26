" vim config
set nocompatible
set encoding=utf-8
filetype plugin indent on
syntax enable
set mouse=a
set ttimeout ttimeoutlen=50
set hidden
set backspace=indent,eol,start
set number
set relativenumber
set scrolloff=8
set laststatus=2
set statusline=%<%f\ %h%w%m%r%=%{&fileformat}\ %{&fenc!=''?&fenc:&enc}\ %p%%\ %l:%c\ 
set wildmenu
set wildignore+=*.o,*.a,*.so,*/.git/*

" tab
set expandtab tabstop=4 shiftwidth=4 softtabstop=4
set autoindent

" searching 
set ignorecase smartcase incsearch hlsearch

" files
set noswapfile
set undofile undodir=~/.vim/undo

" theme
set background=dark
colorscheme moonfly
set cursorline cursorlineopt=number

" binds
let mapleader = ' '
nnoremap <silent> <Esc><Esc> :nohlsearch<CR>

" shift+k/j move selected line up/down
xnoremap J :m '>+1<CR>gv=gv 
xnoremap K :m '<-2<CR>gv=gv

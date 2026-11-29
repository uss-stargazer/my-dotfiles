" - Options -------------------------------------

" General
set ruler
set number
set relativenumber
set splitright
set nowrap
set cursorline
set noerrorbells
set noautochdir
set clipboard=unnamed
set iskeyword+=-

" Display
syntax enable
colorscheme habamax
set guicursor=n-v-c-sm:block,i-ci-ve:ver25,r-cr-o:hor20

" Text width
set textwidth=80
set colorcolumn=80
set formatoptions+=t

" Indents
set tabstop=2
set shiftwidth=2
set softtabstop=2
set expandtab
set smarttab
set smartindent
set autoindent
set backspace=indent,eol,start

" Search
set ignorecase
set smartcase
set hlsearch
set incsearch

" File stuff
set nobackup
set nowritebackup
set noswapfile
set undofile
set updatetime=300
set timeoutlen=500
set ttimeoutlen=0
set autoread
set noautowrite
set undodir=~/.vim/undodir
set ffs=unix,dos,mac

" - Mappings ------------------------------------

let g:mapleader=" "

" Alt escape
if $PREFIX =~ '^com\.termux.*$'
  " Mobile-friendly alternative to jk
  inoremap fj <esc>
  inoremap jf <esc>
else
  inoremap jk <esc>
  inoremap kj <esc>
endif

" Quick write
nmap <leader>w :w<cr>

" Window navigation and resizing
nmap <c-h> <c-w>h
nmap <c-j> <c-w>j
nmap <c-k> <c-w>k
nmap <c-l> <c-w>l
nmap <a-h> :vertical resize -2<cr>
nmap <a-j> :resize -2<cr>
nmap <a-k> :resize +2<cr>
nmap <a-l> :vertical resize +2<cr>

" Window splitting
nmap <leader>sv :vsplit<cr>
nmap <leader>sh :split<cr>

" Better indenting in visual mode
vmap < <gv
vmap > >gv

" Move lines up/down
nmap <a-j> :m .+1<cr>==
nmap <a-k> :m .-2<cr>==
vmap <a-j> :m '>+1<cr>gv=gv
vmap <a-k> :m '<-2<cr>gv=gv

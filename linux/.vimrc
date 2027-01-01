syntax on
"set number
"set relativenumber
set tabstop=4
set shiftwidth=4
set softtabstop=4
set expandtab
filetype plugin indent on
set autoindent
set cindent
set cinoptions={0,}0,n-s,+0,p0,:0,l1,g0,t0
set hlsearch
set incsearch
set ignorecase
set smartcase
set mouse=a
set clipboard=unnamedplus
" Nice theme config
set termguicolors
set background=dark
let g:tokyonight_style = 'storm'
let g:tokyonight_enable_italic = 1
colorscheme tokyonight
set cursorline
set scrolloff=8
set showcmd
set wildmenu
set laststatus=2
set statusline=%f\ %m%=%l:%c\ %p%%

" F5 : compiler et lancer
nnoremap <F5> :w<CR>:!gcc -Wall -Wextra -g -std=c11 % -o %< && ./%<<CR>

" F6 : compiler et lancer GDB
nnoremap <F6> :w<CR>:!gcc -Wall -Wextra -g -std=c11 % -o %< && gdb ./%<<CR>

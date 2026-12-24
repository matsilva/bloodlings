" Minimal, deterministic editor setup for the recording (nvim --clean -u demo.vim).
set nocompatible
set termguicolors
set number
set noautoindent nosmartindent nocindent indentexpr=
filetype plugin indent off
syntax on
set laststatus=2 noshowmode noruler shortmess+=IF
set signcolumn=no nowrap scrolloff=3
set fillchars=eob:\ 
colorscheme habamax
" Blood reads close enough to Rust for highlighting.
autocmd BufRead,BufNewFile *.blood setlocal filetype=rust
autocmd FileType rust setlocal indentexpr= noautoindent
set statusline=\ %f\ %m%=%l:%c\ 
hi StatusLine guifg=#e6e6e6 guibg=#5f0000 gui=bold
hi StatusLineNC guifg=#888888 guibg=#262626

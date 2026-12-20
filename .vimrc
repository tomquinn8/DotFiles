" ============================================================
"  .vimrc
" ============================================================

" Load Vim's sensible defaults (skipped whenever a ~/.vimrc exists).
" Provides: filetype plugin indent on, syntax on, backspace, wildmenu,
" showcmd, history, ttimeoutlen, incsearch, last-position jump, etc.
unlet! skip_defaults_vim
source $VIMRUNTIME/defaults.vim

set encoding=utf-8

" ------------------------------------------------------------
"  Appearance
" ------------------------------------------------------------
set number relativenumber
set signcolumn=yes               " stop text shifting when signs appear
set showmode
set list listchars=tab:→\ ,trail:·,nbsp:␣
" Hide the trailing-space dot while typing (it flickers after every space),
" show it again on leaving insert mode
augroup TrailInInsert
  autocmd!
  autocmd InsertEnter * setlocal listchars-=trail:·
  autocmd InsertLeave * setlocal listchars+=trail:·
augroup END

" Bar cursor in insert mode, underline in replace, block in normal
let &t_SI = "\e[6 q"
let &t_SR = "\e[4 q"
let &t_EI = "\e[2 q"

" ------------------------------------------------------------
"  Indentation
" ------------------------------------------------------------
set autoindent                   " filetype indent rules do the rest
set tabstop=4 softtabstop=4 shiftwidth=4
set expandtab
set shiftround

" ------------------------------------------------------------
"  Search
" ------------------------------------------------------------
set hlsearch
set incsearch

" ------------------------------------------------------------
"  Wrapping & scrolling
" ------------------------------------------------------------
set display+=lastline
set linebreak
set breakindent                  " wrapped lines keep their indentation
set showbreak=▹
set scrolloff=8
set sidescrolloff=5

" ------------------------------------------------------------
"  Behaviour
" ------------------------------------------------------------
set clipboard=unnamedplus        " use the system clipboard
set hidden                       " switch buffers without saving
set splitright splitbelow
set mouse=a
set autoread                     " reload files changed outside Vim
set updatetime=300
set wildoptions=pum              " popup menu for : completion

" ------------------------------------------------------------
"  Files: no swap/backup, but persistent undo
" ------------------------------------------------------------
set noswapfile
set nobackup
let s:undodir = expand('~/.vim/undo')
if !isdirectory(s:undodir)
  call mkdir(s:undodir, 'p', 0700)
endif
let &undodir = s:undodir . '//'
set undofile

" ------------------------------------------------------------
"  Status line
" ------------------------------------------------------------
set laststatus=2
set noruler
set statusline=                          " reset so re-sourcing doesn't duplicate
set statusline+=\ %F\ %m%r               " full path, modified/readonly flags
set statusline+=%=                       " right-align from here
set statusline+=%y\ \                    " filetype
set statusline+=%{wordcount().words}w\ \ " word count
set statusline+=%l:%c\ \ %p%%\           " line:col, percentage

" ------------------------------------------------------------
"  Built-in packages
" ------------------------------------------------------------
silent! packadd comment          " gcc / gc{motion} to toggle comments
silent! packadd hlyank           " briefly highlight yanked text
silent! packadd editorconfig     " respect .editorconfig files

" ------------------------------------------------------------
"  Mappings
" ------------------------------------------------------------
let mapleader = " "

" Clear search highlighting
nnoremap <silent> <leader>/ :nohlsearch<CR>

" Quick save / quit
nnoremap <leader>w :w<CR>
nnoremap <leader>q :q<CR>

" Move between splits with Ctrl+h/j/k/l
nnoremap <C-h> <C-w>h
nnoremap <C-j> <C-w>j
nnoremap <C-k> <C-w>k
nnoremap <C-l> <C-w>l

" Buffer navigation
nnoremap <leader>n :bnext<CR>
nnoremap <leader>p :bprevious<CR>

" Move selected lines up/down in visual mode
vnoremap J :m '>+1<CR>gv=gv
vnoremap K :m '<-2<CR>gv=gv

" Keep selection when indenting in visual mode
vnoremap < <gv
vnoremap > >gv

" Y yanks to end of line (consistent with D and C)
nnoremap Y y$

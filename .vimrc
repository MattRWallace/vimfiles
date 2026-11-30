" ~/.vim/.vimrc  (Vim 8.2+/9, vim-plug)

" ---------- bootstrap vim-plug ----------
if empty(glob('~/.vim/autoload/plug.vim'))
  silent !curl -fLo ~/.vim/autoload/plug.vim --create-dirs
    \ https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim
  autocmd VimEnter * PlugInstall --sync | source $MYVIMRC
endif

" must be set before ALE loads
let g:ale_completion_enabled = 1

call plug#begin('~/.vim/plugged')
Plug 'tomasr/molokai'
Plug 'itchyny/lightline.vim'
Plug 'junegunn/fzf', { 'do': { -> fzf#install() } }
Plug 'junegunn/fzf.vim'
Plug 'preservim/nerdtree'
Plug 'mbbill/undotree'
Plug 'easymotion/vim-easymotion'
Plug 'nathanaelkane/vim-indent-guides'
Plug 'ap/vim-css-color'
Plug 'alvan/vim-closetag'
Plug 'godlygeek/tabular'
Plug 'tpope/vim-fugitive'
Plug 'tpope/vim-commentary'
Plug 'tpope/vim-sleuth'
Plug 'sheerun/vim-polyglot'          " replaces python.vim, python_match, vim-csharp, PIV, css/sass tweaks
Plug 'dense-analysis/ale'            " replaces syntastic, neocomplcache/neocomplete, python-mode, YCM
if executable('ctags')
  Plug 'preservim/tagbar'
endif
call plug#end()                      " also enables filetype plugin indent + syntax

" ---------- appearance ----------
set background=dark
if has('termguicolors') | set termguicolors | else | set t_Co=256 | endif
silent! colorscheme molokai
set cursorline number
set laststatus=2 noshowmode          " lightline shows the mode

" ---------- general ----------
scriptencoding utf-8
set shortmess+=filmnrxoOtT
set history=1000 hidden nospell
set backspace=indent,eol,start
set showmatch incsearch hlsearch ignorecase
set wildmenu wildmode=list:longest,full
set whichwrap=b,s,h,l,<,>,[,]
set scrolljump=5 scrolloff=3 winminheight=0 linespace=0
set nowrap autoindent
set shiftwidth=4 softtabstop=4 tabstop=4 noexpandtab
set pastetoggle=<F12>

" backups/undo/swap in one place instead of next to your source
for s:d in ['backup', 'undo', 'swap']
  call mkdir($HOME . '/.vim/' . s:d, 'p', 0700)
endfor
set backup backupdir=~/.vim/backup// directory=~/.vim/swap//
if has('persistent_undo')
  set undofile undodir=~/.vim/undo// undolevels=1000 undoreload=10000
endif

let g:tex_flavor = 'latex'
set grepprg=grep\ -nH\ $*

" ---------- mappings ----------
let mapleader = ','
nnoremap <C-J> <C-W>j
nnoremap <C-K> <C-W>k
nnoremap <C-L> <C-W>l
nnoremap <C-H> <C-W>h
nnoremap j gj
nnoremap k gk
nnoremap Y y$
nnoremap <silent> <leader><space> :nohlsearch<CR>
vnoremap < <gv
vnoremap > >gv
cnoremap w!! w !sudo tee % >/dev/null
cnoreabbrev Tabe tabe

command! -bang -nargs=* -complete=file E  e<bang> <args>
command! -bang -nargs=* -complete=file W  w<bang> <args>
command! -bang -nargs=* -complete=file Wq wq<bang> <args>
command! -bang -nargs=* -complete=file WQ wq<bang> <args>
command! -bang Wa wa<bang>
command! -bang WA wa<bang>
command! -bang Q  q<bang>
command! -bang QA qa<bang>
command! -bang Qa qa<bang>

" ---------- filetype tweaks ----------
augroup vimrc_ft
  autocmd!
  autocmd BufNewFile,BufRead *.scss,*.sass set filetype=css
  autocmd BufNewFile,BufRead *.html.twig set filetype=html.twig
  autocmd FileType cs setlocal foldmarker={,} foldlevelstart=2
        \ foldtext=substitute(getline(v:foldstart),'{.*','{...}','')
  autocmd FileType cs setlocal errorformat=\ %#%f(%l\\\,%c):\ error\ CS%n:\ %m
  autocmd BufWritePre *.c,*.cpp,*.java,*.php,*.js,*.py,*.twig,*.xml,*.yml call TrimWhitespace()
augroup END

function! TrimWhitespace() abort
  let l:v = winsaveview()
  keeppatterns %s/\s\+$//e
  call winrestview(l:v)
endfunction

" ---------- ALE (lint + LSP + completion) ----------
let g:ale_linters = {
      \ 'python':     ['pyright', 'ruff'],
      \ 'php':        ['intelephense', 'phpcs'],
      \ 'c':          ['clangd'],
      \ 'cpp':        ['clangd'],
      \ 'cs':         ['OmniSharp'],
      \ 'java':       ['javac'],
      \ 'javascript': ['eslint', 'tsserver'],
      \ }
let g:ale_php_phpcs_standard = 'YMC'   " from your old RunPhpcs()
nnoremap <silent> gd :ALEGoToDefinition<CR>
nnoremap <silent> gr :ALEFindReferences<CR>
nnoremap <silent> K  :ALEHover<CR>
nnoremap <silent> [d :ALEPreviousWrap<CR>
nnoremap <silent> ]d :ALENextWrap<CR>
inoremap <expr> <Tab>   pumvisible() ? "\<C-n>" : "\<Tab>"
inoremap <expr> <S-Tab> pumvisible() ? "\<C-p>" : "\<S-Tab>"

" ---------- fzf (replaces ctrlp + ack.vim) ----------
command! ProjectFiles
      \ execute system('git rev-parse --is-inside-work-tree 2>/dev/null') =~ 'true'
      \ ? 'GFiles --cached --others --exclude-standard' : 'Files'
nnoremap <silent> <C-p>     :ProjectFiles<CR>
nnoremap <silent> <leader>r :History<CR>
nnoremap <leader>/ :Rg<Space>

" ---------- Tabularize ----------
for s:c in ['&', '=', ':', ',']
  execute 'nnoremap <Leader>a' . s:c . ' :Tabularize /' . s:c . '<CR>'
  execute 'vnoremap <Leader>a' . s:c . ' :Tabularize /' . s:c . '<CR>'
endfor
nnoremap <Leader>a:: :Tabularize /:\zs<CR>
vnoremap <Leader>a:: :Tabularize /:\zs<CR>
nnoremap <Leader>a<Bar> :Tabularize /<Bar><CR>
vnoremap <Leader>a<Bar> :Tabularize /<Bar><CR>

" ---------- easymotion / tagbar / lightline ----------
hi link EasyMotionTarget ErrorMsg
hi link EasyMotionShade Comment
let g:tagbar_left = 1
let g:lightline = {
      \ 'active': { 'left': [['mode', 'paste'], ['branch', 'filename', 'modified']] },
      \ 'component_function': { 'branch': 'FugitiveHead' },
      \ }

" ---------- sidebar cycle: NERDTree -> Tagbar -> Undotree -> none ----------
function! s:TreeOpen() abort
  return exists('g:NERDTree') && g:NERDTree.IsOpen()
endfunction
function! s:TagbarOpen() abort
  return bufwinnr('__Tagbar__') != -1
endfunction
function! s:UndoOpen() abort
  return exists('t:undotree') && t:undotree.IsVisible()
endfunction

function! SidebarCycle() abort
  if s:TreeOpen()
    NERDTreeClose
    if exists(':TagbarOpen') | TagbarOpen | else | UndotreeShow | endif
  elseif s:TagbarOpen()
    TagbarClose
    UndotreeShow
  elseif s:UndoOpen()
    UndotreeHide
  else
    NERDTree
  endif
endfunction
nnoremap <silent> <F9> :call SidebarCycle()<CR>
inoremap <silent> <F9> <C-o>:call SidebarCycle()<CR>
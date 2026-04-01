" Lean reproducible Vim setup for development.

set nocompatible
set encoding=utf-8
filetype plugin indent on
syntax on

set number
set relativenumber
set cursorline
set hidden
set mouse=a
set updatetime=300
set signcolumn=yes
set splitbelow
set splitright
set incsearch
set hlsearch
set ignorecase
set smartcase
set wildmenu
set wildmode=longest:full,full
set completeopt=menuone,noinsert,noselect,popuphidden
set shortmess+=c
set expandtab
set shiftwidth=2
set tabstop=2
set softtabstop=2
set smartindent
set clipboard=

if has('termguicolors')
  set termguicolors
endif

let mapleader = " "

" Native package loading. Plugins are installed under ~/.vim/pack/dev/start.
" Run scripts/install_vim_plugins.sh to clone them.
packloadall

let g:material_theme_style = 'palenight'
set background=dark
silent! colorscheme material

" NERDTree
nnoremap <leader>n :NERDTreeToggle<CR>
nnoremap <leader>f :NERDTreeFind<CR>
" Many terminals send Alt+1 as ESC followed by 1.
nnoremap <Esc>1 :NERDTreeToggle<CR>
let g:NERDTreeQuitOnOpen = 0
let g:NERDTreeShowHidden = 1
let g:NERDTreeMinimalUI = 1
let g:NERDTreeDirArrows = 1
let g:NERDTreeHijackNetrw = 1
let g:webdevicons_enable_nerdtree = 1
let g:webdevicons_enable = 1

function! s:smart_quit_cmd() abort
  if getcmdtype() !=# ':' || getcmdline() !=# 'q'
    return 'q'
  endif

  if exists('b:NERDTree') && b:NERDTree.isTabTree() && winnr('$') == 2
    return 'qa'
  endif

  return 'q'
endfunction

cnoreabbrev <expr> q <SID>smart_quit_cmd()

function! s:toggle_nerdtree_focus() abort
  if exists('b:NERDTree') && b:NERDTree.isTabTree()
    wincmd p
    return
  endif

  if exists('t:NERDTreeBufName')
    let l:tree_win = bufwinnr(t:NERDTreeBufName)
    if l:tree_win > 0
      execute l:tree_win . 'wincmd w'
      return
    endif
  endif

  NERDTreeFocus
endfunction

nnoremap <Tab> :call <SID>toggle_nerdtree_focus()<CR>

augroup nerdtree_startup
  autocmd!
  autocmd StdinReadPre * let s:std_in = 1
  autocmd VimEnter * if argc() == 0 && !exists('s:std_in') | NERDTree | endif
  autocmd VimEnter * if argc() == 1 && isdirectory(argv(0)) && !exists('s:std_in') | execute 'cd' fnameescape(argv(0)) | NERDTree . | wincmd p | enew | endif
augroup END

augroup nerdtree_local_maps
  autocmd!
  autocmd FileType nerdtree nnoremap <buffer> q :qa<CR>
augroup END

" Completion UX
let g:asyncomplete_auto_popup = 1
let g:asyncomplete_auto_completeopt = 0
inoremap <expr> <Tab> pumvisible() ? "\<C-n>" : "\<Tab>"
inoremap <expr> <S-Tab> pumvisible() ? "\<C-p>" : "\<S-Tab>"
inoremap <expr> <CR> pumvisible() ? asyncomplete#close_popup() . "\<CR>" : "\<CR>"

" vim-lsp defaults
let g:lsp_diagnostics_echo_cursor = 1
let g:lsp_diagnostics_highlights_enabled = 1
let g:lsp_diagnostics_signs_enabled = 1
let g:lsp_document_highlight_enabled = 1
let g:lsp_fold_enabled = 0
let g:lsp_preview_keep_focus = 1

function! s:on_lsp_buffer_enabled() abort
  setlocal omnifunc=lsp#complete
  if exists('+tagfunc')
    setlocal tagfunc=lsp#tagfunc
  endif

  nmap <buffer> gd <plug>(lsp-definition)
  nmap <buffer> gD <plug>(lsp-declaration)
  nmap <buffer> gr <plug>(lsp-references)
  nmap <buffer> gi <plug>(lsp-implementation)
  nmap <buffer> gt <plug>(lsp-type-definition)
  nmap <buffer> K <plug>(lsp-hover)
  nmap <buffer> <leader>rn <plug>(lsp-rename)
  nmap <buffer> <leader>ca <plug>(lsp-code-action)
  nmap <buffer> [g <plug>(lsp-previous-diagnostic)
  nmap <buffer> ]g <plug>(lsp-next-diagnostic)
endfunction

augroup vim_lsp_install
  autocmd!
  autocmd User lsp_buffer_enabled call s:on_lsp_buffer_enabled()
augroup END

" A few filetype-specific indent defaults.
autocmd FileType python setlocal shiftwidth=4 tabstop=4 softtabstop=4
autocmd FileType go setlocal noexpandtab shiftwidth=4 tabstop=4 softtabstop=4
autocmd FileType make setlocal noexpandtab

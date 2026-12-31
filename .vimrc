"= Plugins =============================================================================

  " to install:
  "   curl -fLo ~/.vim/autoload/plug.vim --create-dirs https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim
  " see https://github.com/junegunn/vim-plug for details
  call plug#begin()

  " Plugs go here
  Plug 'sderev/alabaster.vim'
  Plug 'preservim/nerdtree'
  Plug 'mg979/vim-visual-multi'
  Plug 'ctrlpvim/ctrlp.vim'
  Plug 'bling/vim-bufferline'
  Plug 'preservim/tagbar'
  Plug 'shougo/neocomplcache.vim'
  Plug 'mileszs/ack.vim'
  Plug 'tpope/vim-commentary'
  Plug 'mustache/vim-mustache-handlebars'
  Plug 'direnv/direnv.vim'

  call plug#end()

"= Initial setup ======================================================================

  set nocompatible              " don't try to be vi-compatible
  filetype on                   " enable file type detection

"= Editing ============================================================================

  set encoding=utf-8            " use utf8 for encoding
  set nowrap                    " don't soft wrap text
  set spell spelllang=en_us     " turn on spell check for US English
  set noswapfile                " don't create swap files
  set hlsearch                  " highlight search matches
  set incsearch                 " highlight search matches as typing
  set scrolloff=3               " start scrolling 3 lines from top/bottom
  set sidescrolloff=6           " start scrolling 6 columns from left/right
  set autoindent                " preserve indentation when moving to insert mode
  set smartindent               " attempt to auto-indent for braces/brackets
  set expandtab                 " insert <Tab> as spaces
  set softtabstop=2             " set 2-space tabs (see option #2 in tabstop setting)
  set shiftwidth=2              " set 2-space tabs (see option #2 in tabstop setting)
  set visualbell                " use visual bell instead of audible one

"= Appearance =========================================================================

  syntax enable                 " enable syntax highlighting
  set t_Co=256                  " set color count to 256

  " slate theme tweaks:
  "   - no background (inherit terminal color)
  "   - search highlights are gray/yellow
  " (note: because this is autocmd it needs to come before the :colorscheme call)
  if has('gui_running')
    set termguicolors
    set guifont=Menlo:h13,Monaco:h13,Courier\ New:h13,-monospace-:h13
    set transparency=5                " 5% transparent bg
    set blur=40                       " add blur radius to background
    set go+=!                         " execute commands in emulated terminal

    autocmd ColorScheme slate hi Normal guibg=#111625
    autocmd ColorScheme slate hi Search guibg=DarkGray guifg=Yellow
    autocmd ColorScheme slate hi SpellBad guibg=DarkRed guifg=White

    autocmd ColorScheme alabaster-dark hi SpellBad guibg=NONE guifg=NONE gui=undercurl guisp=Red
    autocmd ColorScheme alabaster-dark hi SpellLocal guibg=NONE guifg=NONE gui=undercurl guisp=Cyan
    autocmd ColorScheme alabaster-dark hi Search guibg=Black guifg=Yellow
    autocmd ColorScheme alabaster-dark hi IncSearch guibg=Black guifg=Yellow
    autocmd ColorScheme alabaster-dark hi Todo guibg=Black guifg=Green

    " function! UpdateColorscheme()
    "   if v:os_appearance == 1  " 1 = dark, 0 = light
    "     colorscheme alabaster-dark
    "   else
    "     colorscheme alabaster
    "   endif
    " endfunction
    " autocmd OSAppearanceChanged * call UpdateColorscheme()
    " call UpdateColorscheme()

    colorscheme alabaster-dark
  else
    autocmd ColorScheme slate hi Normal guibg=NONE ctermbg=NONE
    autocmd ColorScheme slate hi Search ctermbg=DarkGray ctermfg=Yellow
    autocmd ColorScheme slate hi SpellBad ctermbg=DarkRed ctermfg=White

    autocmd ColorScheme alabaster-dark hi SpellBad ctermbg=NONE ctermfg=Red
    autocmd ColorScheme alabaster-dark hi SpellLocal ctermbg=NONE ctermfg=Cyan
    autocmd ColorScheme alabaster-dark hi Search ctermbg=Black ctermfg=Yellow
    autocmd ColorScheme alabaster-dark hi IncSearch ctermbg=Black ctermfg=Yellow
    autocmd ColorScheme alabaster-dark hi Todo ctermfg=Black ctermfg=Green

    colorscheme slate
  endif

  " use "██" for tabs and "∙" for trailing spaces
  set list listchars=tab:██,trail:∙

  "statusline
  set statusline=%f\ %h%w%m%r\ %=%(%l,%c%V\ %=\ %P%)\ %y

  set cursorline                " highlight the current line

  " Position the (global) quickfix window at the very bottom of the window
  " (useful for making sure that it appears underneath splits)
  "
  " NOTE: Using a check here to make sure that window-specific location-lists
  " aren't effected, as they use the same `FileType` as quickfix-lists.
  autocmd FileType qf if (getwininfo(win_getid())[0].loclist != 1) | wincmd J | endif

  let &errorformat = '%*[^:]/lua: %f:%l: %m,lua: %f:%l: %m,' . &errorformat
  let &errorformat .= ',%f(%l\,%c):\ error\ %m'

  " custom file extension mappings
  augroup custom_filetypes
    autocmd!
    autocmd BufRead,BufNewFile *.html.elua setfiletype html
  augroup END

"= Performance ========================================================================

  set synmaxcol=200             " turn off syntax on lines longer than 200 chars

"= Shortcuts ===========================================================================

  let mapleader = ','           " comma as leader key

  " turn of highlighted searches
  nmap <Leader>s :noh<CR>

  " File operations
  nmap <Leader>w :w<CR>    " save buffer
  nmap <Leader>d :bd<CR>   " close buffer

  " NERDTree
  nmap <Leader>n :NERDTreeToggle<CR>

  " Buffer switching
  nmap <Leader>b :BuffergatorToggle<CR>
  nmap ]b :bn<CR>
  nmap [b :bp<CR>

  " Open vimrc
  nmap \r :e $MYVIMRC<CR>

  " Compiling and fixing
  nmap <silent> <Leader>g :silent! setlocal makeprg=sh\ build.sh<CR>:make<CR>:cw<CR>
  nmap <Leader>r :! ./run.sh<CR>
  nmap <Leader>t :! ./test.sh<CR>
  nmap <Leader>R :exe ':! ./debug.sh "'. expand('%') .':'. line('.') .':'. col('.') .'"'<CR><CR>
  nmap ]t :cnext<CR>
  nmap [t :cprev<CR>
  nmap ]T :cfirst<CR>
  nmap [T :clast<CR>

  " Easy window switching
  nmap <Leader>h :wincmd<space>h<CR>
  nmap <Leader>j :wincmd<space>j<CR>
  nmap <Leader>k :wincmd<space>k<CR>
  nmap <Leader>l :wincmd<space>l<CR>

  " Terminal
  " vim-powered terminal in split window
  map <Leader>` :term ++close<cr>
  tmap <Leader>` <c-w>:term ++close<cr>

  " Tagbar
  nmap <Leader>y :TagbarOpen fjc<CR>

  " vim-powered terminal in new tab
  map <Leader>~ :tab term ++close<cr>
  tmap <Leader>~ <c-w>:tab term ++close<cr>

  " auto-complete
  inoremap <silent> <CR> <C-r>=<SID>my_cr_function()<CR>
  function! s:my_cr_function()
    return pumvisible() ? neocomplcache#close_popup() : "\<CR>"
  endfunction
  inoremap <expr><TAB>  pumvisible() ? "\<C-n>" : "\<TAB>"

"= Language Overrides ==================================================================

  autocmd FileType c setlocal softtabstop=4 shiftwidth=4 expandtab
  autocmd FileType cpp setlocal softtabstop=4 shiftwidth=4 expandtab
  autocmd FileType objcpp setlocal softtabstop=4 shiftwidth=4 expandtab
  autocmd FileType objc setlocal softtabstop=4 shiftwidth=4 expandtab
  autocmd FileType go setlocal noexpandtab tabstop=4 shiftwidth=4 softtabstop=4
  autocmd FileType go setlocal listchars=tab:\ \ ,trail:∙

  " open tagbar automatically
  autocmd FileType * nested :call tagbar#autoopen(0)

"= Buffergator ==========================================================================

  let g:buffergator_suppress_keymaps = 1    " turn off automatic keybinds

"= NERDTree =============================================================================

  let g:NERDTreeChDirMode = 2     " auto change working directory to match nerdtree root
  let g:NERDTreeQuitOnOpen = 1    " close file window on open

"= Ctrl-P ===============================================================================

  let g:ctrlp_working_path_mode = 0     " no auto-project root detection

"= NeoComplCache ========================================================================

  let g:acp_enableAtStartup = 0
  let g:neocomplcache_enable_auto_select = 1
  let g:neocomplcache_enable_at_startup = 1
  let g:neocomplcache_enable_smart_case = 1
  let g:neocomplcache_min_syntax_length = 3
  let g:neocomplcache_lock_buffer_name_pattern = '\*ku\*'


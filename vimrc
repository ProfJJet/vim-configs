" vim-plug {{{
call plug#begin()
Plug 'tpope/vim-repeat'
Plug 'tpope/vim-surround'
Plug 'tpope/vim-unimpaired'
Plug 'tpope/vim-vinegar'
Plug 'tpope/vim-abolish'
Plug 'github/copilot.vim'
Plug 'tommcdo/vim-lion'
Plug 'tommcdo/vim-exchange'
Plug 'justinmk/vim-sneak'
Plug 'wellle/targets.vim'
Plug 'michaeljsmith/vim-indent-object'
if !exists('g:vscode')
Plug 'arcticicestudio/nord-vim'
Plug 'tpope/vim-commentary'
Plug 'tpope/vim-fugitive'
Plug 'tpope/vim-rhubarb'
" Plug 'SirVer/ultisnips'
Plug 'fcpg/vim-altscreen'
Plug 'wellle/context.vim'
Plug 'mileszs/ack.vim'
Plug 'yssl/QFEnter'
Plug 'mbbill/undotree'
Plug 'simeji/winresizer'
Plug 'Konfekt/FastFold'
Plug 'tmhedberg/SimpylFold'
Plug 'machakann/vim-highlightedyank'
Plug 'rishi-opensource/vim-claude-code'
Plug 'junegunn/fzf', { 'do': { -> fzf#install() } }
Plug 'junegunn/fzf.vim'
Plug 'neoclide/coc.nvim', {'branch': 'release'}
endif
call plug#end()
" }}}

" Training maps and abbreviations {{{
if !exists('g:vscode')
call misc#SetupCommandAlias("diffthis","echo 'Use other methods'")
call misc#SetupCommandAlias("diffoff","echo 'Use other methods'")
endif
" }}}

"General {{{
let mapleader = " "
let maplocalleader = "\\"
set number "relativenumber "Line numbering
set backspace=indent,eol,start
set hidden "Allow hiding unsaved buffers
set ruler  "Show cursor location in status bar
set splitright splitbelow "New windows appear on the right and bottom
set linebreak "Line break on word rather than char
set scrolloff=2
set nrformats-=octal "Doesn't recognize octal <C-a>
set showbreak=▹ "Use a ▹ to signify soft-line break
set hlsearch incsearch "Search and Partial searched results will be highlighted
set ignorecase smartcase "Case insensitive unless an uppercase is used
set noswapfile
set nobackup
set nowritebackup
set undofile " Persistent undo history
set history=1000
set undolevels=1000 " Allow 1000 undos

if !exists('g:vscode')
filetype plugin indent on
syntax enable
colorscheme my_nord
set shell=/bin/zsh
set laststatus=2 "Always display status bar
set statusline=%<%f\ %h%m%r%=%-14.(%l,%c%V%)\ %P\ [%{winnr()}]
" set noequalalways "Stops windows autoresizing
set wildmode=list:longest,full "Behaviour of tab in command-line mode
set foldmethod=indent
set belloff=all
set cursorcolumn
set tags=./.tags,.tags;
command! -nargs=0 Tags execute "!ctags -R -f ./.tags . --exclude=.git --exclude=node_modules"
command! -bang BD call DeleteBuffer(<bang>0)
" set errorformat=%f\|%l\ col\ %c-%k\|%m " Enable reading of the quickfix list
endif

if has('nvim')
set undodir=~/.config/nvim/undodir " Store undo files here
else
set undodir=~/.vim/undodir " Store undo files here
endif
"}}}

"Tabs {{{
if !exists('g:vscode')
set autoindent "Allows = to auto indent file
set expandtab "Use spaces not tab chars
set softtabstop=4 "insert mode tab/<BS> length
set shiftwidth=4 "normal mode <\> length
set tabstop=4 "tab char width
command! -nargs=* Stab call Stab(<f-args>)
endif
" }}}

"General Mappings{{{
nnoremap <leader>< <iB"byViBvaBV"_d"bP
cnoremap <C-N> <Down>
cnoremap <C-P> <Up>
inoremap <C-U> <C-G>u<C-U>
nnoremap Q @q
nnoremap <silent> * <Cmd>let @/='\C\<'.expand('<cword>').'\>' <bar> call histadd("/", @/) <bar> set hlsearch<CR>
nnoremap <silent> g* <Cmd>let @/='\C'.expand('<cword>') <bar> call histadd("/", @/) <bar> set hlsearch<CR>
xnoremap <silent> * :<C-u>call VSetSearch()<CR>
xnoremap <silent> g* :<C-u>call VSetSearch()<CR>
nnoremap & <Cmd>&&<CR>
xnoremap & <Cmd>&&<CR>
nnoremap <leader>h <Nop>

if !exists('g:vscode')
noremap! <C-BS> <C-W>
noremap! <C-J> <C-W>
nnoremap <C-w>a <Cmd>call ApplyWindow(v:count)<CR>
nnoremap <C-w><C-a> <Cmd>call ApplyWindow(v:count)<CR>
nnoremap <C-w>g <Cmd>call GetWindow(v:count)<CR>
nnoremap <C-w><C-g> <Cmd>call GetWindow(v:count)<CR>
nnoremap <C-w>m <Cmd>call MoveWindow(v:count)<CR>
nnoremap <C-w><C-m> <Cmd>call MoveWindow(v:count)<CR>
nnoremap <C-w>e <Cmd>call ExchangeWindows(v:count)<CR>
nnoremap <C-w><C-e> <Cmd>call ExchangeWindows(v:count)<CR>
nnoremap <leader>b <Cmd>ls<cr>:b<space>
nnoremap <leader>ev <Cmd>vs $MYVIMRC<cr>
nnoremap <leader>cd <Cmd>tcd %:p:h<cr>:pwd<cr>
" nnoremap <leader>F <Cmd>let &l:foldcolumn=(&l:foldcolumn ? 0 : 4)<cr>
nnoremap <leader>J <Cmd>call codeOutput#Close()<cr>
nnoremap <leader>d mc:%s/\s\+$//e \| noh<CR>`c
nnoremap <C-W>T <Cmd>tab split<cr>
tmap <C-[><C-W> <C-W>
" xnoremap <leader>g "vy:Ack! -F 'v'
" nnoremap <leader>v <Cmd>r!powershell.exe get-clipboard<cr>
" xnoremap <leader>y "vy<Cmd>call system('clip.exe', @v)<cr>
nnoremap <leader>f <Cmd>Files<cr>
xnoremap <leader>f "wy:Files<cr>'<Cmd>call feedkeys(@w, 't')<cr>
nnoremap <leader>F <Cmd>GFiles<cr>
xnoremap <leader>F "wy:GFiles<cr>'<Cmd>call feedkeys(@w, 't')<cr>
nnoremap <leader>g <Cmd>RgNoFile<cr>
xnoremap <leader>g "wy:RgNoFile<cr>'<Cmd>call feedkeys(@w, 't')<cr>
nnoremap <leader>G <Cmd>RgNoFileGitOnly<cr>
xnoremap <leader>G "wy:RgNoFileGitOnly<cr>'<Cmd>call feedkeys(@w, 't')<cr>
nnoremap <leader>/ <Cmd>BLines<cr>
xnoremap <leader>/ "wy:BLines<cr>'<Cmd>call feedkeys(@w, 't')<cr>
nnoremap <leader>v <Cmd>Gvdiff<cr>
nnoremap gb <Cmd>G blame<cr>
nnoremap gh <Cmd>0Gllog<cr>
inoremap <silent><script><expr> <C-]> copilot#Accept("")
tnoremap <silent><script><expr> <C-]> copilot#Accept("")
inoremap <C-\> <Plug>(copilot-accept-word)
tnoremap <C-\> <Plug>(copilot-accept-word)

if has('nvim')
  noremap! <M-BS> <C-W>
  nnoremap <F19> <Cmd>History:<cr>
  vnoremap <F19> <Cmd>History: '<,'><cr>
  vnoremap <F19> :History:<cr>'<,'>
  tnoremap <F19> <Cmd>History:<cr>
  tnoremap : <C-\><C-O>:
  tnoremap <C-V>: :
  tnoremap <C-O> <C-\><C-N>
  tnoremap ]b <C-\><C-O>:bnext<cr>
  tnoremap [b <C-\><C-O>:bprev<cr>
  tnoremap gt <C-\><C-O>:tabnext<cr>
  tnoremap gT <C-\><C-O>:tabprev<cr>
  tnoremap <C-^> <C-\><C-O>:b#<cr>
  tnoremap <C-W>T <C-\><C-O>:tab split<cr>
  tnoremap <C-W>H <C-\><C-N><C-W>H
  tnoremap <C-W>J <C-\><C-N><C-W>J
  tnoremap <C-W>K <C-\><C-N><C-W>K
  tnoremap <C-W>L <C-\><C-N><C-W>L
  tnoremap <C-W>h <C-\><C-N><C-W>h
  tnoremap <C-W>j <C-\><C-N><C-W>j
  tnoremap <C-W>k <C-\><C-N><C-W>k
  tnoremap <C-W>l <C-\><C-N><C-W>l
else
  nnoremap [33~ <Cmd>History:<cr>
  tnoremap [33~ <Cmd>History:<cr>
  vnoremap [33~ :History:<cr>'<,'>
  tnoremap : <C-W>:
  tnoremap <C-V>: :
  tnoremap <C-O> <C-W>N
  tnoremap ]b <C-W>:bnext<cr>
  tnoremap [b <C-W>:bprev<cr>
  tnoremap gt <C-W>:tabnext<cr>
  tnoremap gT <C-W>:tabprev<cr>
  tnoremap <C-^> <C-W>:b#<cr>
  tnoremap <C-W>T <C-W>:tab split<cr>
  tnoremap <C-W>T <C-W>:tab split<cr>
  nnoremap <leader>y "+y
  vnoremap <leader>y "+y
  " nnoremap <leader>Y <Cmd>let tnum = term_start(getline('.'))<cr>
  " nnoremap <leader>y <Cmd>call term_sendkeys(tnum, getline('.')."\n")<cr>
  " vnoremap <leader>Y <Cmd>let tnum = term_start(getline('.'))<cr>
  " vnoremap <leader>y <Cmd>call term_sendkeys(tnum, getline('.')."\n")<cr>
  command! -nargs=0 SetTerm let tnum = bufnr()
  command! BufOnly silent! execute "%bd|e#|bd#"


" vnoremap <leader>y :<C-u>call SendVisualSelectionToTerm()<CR>
augroup TerminalSettings
  autocmd!
  " autocmd TerminalOpen * setlocal nonumber norelativenumber signcolumn=no | startinsert
  " autocmd BufWinEnter,WinEnter !/bin/zsh* if &buftype == 'terminal' && mode() != 't' | silent! call feedkeys("i") | endif
augroup END

function GetVisualSelection()
    let l
endfunction

function! SendVisualSelectionToTerm()
  " Save the current register
  let l:save_reg = @"

  " Copy the visually selected text to the unnamed register
  normal! gv"ay

  " Send the text to the terminal
  call term_sendkeys(tnum, @a . "\n")

  " Restore the saved register
  let @" = l:save_reg
endfunction
endif
else
xnoremap gc  <Plug>VSCodeCommentary
nnoremap gc  <Plug>VSCodeCommentary
onoremap gc  <Plug>VSCodeCommentary
nnoremap gcc <Plug>VSCodeCommentaryLine
nnoremap gy  <Cmd>call VSCodeCall('editor.action.goToTypeDefinition')<CR>
nnoremap j  <Cmd>call VSCodeCall('cursorDown')<CR>
nnoremap k  <Cmd>call VSCodeCall('cursorUp')<CR>
nnoremap za <Cmd>call VSCodeCall('editor.toggleFold')<CR>
nnoremap zA <Cmd>call VSCodeCall('editor.toggleFoldRecursively')<CR>
nnoremap zo <Cmd>call VSCodeCall('editor.unfold')<CR>
nnoremap zO <Cmd>call VSCodeCall('editor.unfoldRecursively')<CR>
nnoremap zc <Cmd>call VSCodeCall('editor.fold')<CR>
nnoremap zC <Cmd>call VSCodeCall('editor.foldRecursively')<CR>
nnoremap zr <Cmd>call VSCodeCall('editor.unfoldAll')<CR>
nnoremap zm <Cmd>call VSCodeCall('editor.foldAll')<CR>
nnoremap zR <Cmd>call VSCodeCall('editor.unfoldAll')<CR>
nnoremap zM <Cmd>call VSCodeCall('editor.foldAll')<CR>
nnoremap <leader>f <Cmd>call VSCodeCall('workbench.action.quickOpen')<CR>
" nnoremap <leader>giw <Cmd>lua require('vscode').action('workbench.action.findInFiles', { args = { query = vim.fn.expand('<cword>') } })<CR>
endif
"}}}


" NeoVim open terminal in terminal mode {{{
if has("nvim") && has("autocmd")
    augroup NeoTerm
        autocmd!
        autocmd TermOpen * startinsert
    augroup END
endif
" }}}

" SFTP abbreviations {{{
if !exists('g:vscode')
call misc#SetupExAlias("mini","sftp://jeremy@192.168.1.226")
call misc#SetupExAlias("ocean","sftp://jeremy@139.59.191.142")
call misc#SetupExAlias("netvm","sftp://admini@10.10.11.13")
endif
" }}}

" Other abbreviations {{{
if !exists('g:vscode')
call misc#SetupCommandAlias("rg","Ack!")
call misc#SetupCommandAlias("W","w")
call misc#SetupCommandAlias("Q","q")
call misc#SetupCommandAlias("ft","set filetype")
call misc#SetupCommandAlias("vt","vert term")
call misc#SetupCommandAlias("do","diffoff!")
call misc#SetupCommandAlias("dt","call DiffAll()")
call misc#SetupCommandAlias("vb","vert belowright")
call misc#SetupCommandAlias("hb","hor belowright")
endif
" }}}

"Plugins {{{
" helptags ALL "Should be run when new plugins are added

" Builtin packages {{{
packadd! matchit "Extends % to work on more complex pairs
packadd! cfilter "Allows filtering the quickfix list
" }}}
"
" Vim-sneak {{{
let g:sneak#label = 1
let g:sneak#use_ic_scs = 1
map f <Plug>Sneak_f
map F <Plug>Sneak_F
map t <Plug>Sneak_t
map T <Plug>Sneak_T
map s <Plug>SneakLabel_s
map S <Plug>SneakLabel_S
"}}}


if !exists('g:vscode')
" Custom {{{
command! -nargs=0 Tpaste call ToggleTermPaste()

"}}}


" Netrw {{{
let g:netrw_altfile=1 " Netrw doesn't become alternate file
" }}}

" Vim-highlightedyank {{{
let g:highlightedyank_highlight_duration = 100
"}}}
"
" winresize {{{
let g:winresizer_vert_resize = 3
let g:winresizer_horiz_resize = 1
let g:winresizer_start_key = '<C-q>'
tnoremap <C-Q> <C-W>:WinResizerStartResize<cr>
" }}}

" vim-surround {{{
let g:surround_no_mappings = 1
nmap gzd <Plug>Dsurround
nmap gzr <Plug>Csurround
nmap gZr <Plug>CSurround
nmap gz  <Plug>Ysurround
nmap gZ  <Plug>YSurround
nmap gzz <Plug>Yssurround
nmap gZz <Plug>YSsurround
xmap gz  <Plug>VSurround
xmap gZ  <Plug>VgSurround
" }}}

" QFEnter {{{
set switchbuf=uselast
let g:qfenter_prevtabwin_policy = 'none'
let g:qfenter_keymap = {}
let g:qfenter_keymap.open = ['<CR>']
let g:qfenter_keymap.vopen = ['v']
let g:qfenter_keymap.hopen = ['o', 's']
let g:qfenter_keymap.topen = ['t']
let g:qfenter_keymap.open_keep = ['<leader><CR>']
let g:qfenter_keymap.vopen_keep = ['<leader>v']
let g:qfenter_keymap.hopen_keep = ['<leader>o', '<leader>s']
let g:qfenter_keymap.topen_keep = ['<leader>t']
" }}}

" UltiSnips {{{
let g:UltiSnipsExpandTrigger="<c-l>"
let g:UltiSnipsJumpForwardTrigger="<c-l>"
let g:UltiSnipsJumpBackwardTrigger="<c-k>"
let g:UltiSnipsEditSplit="vertical"
" }}}

" Vimtex {{{
let g:tex_flavor='latex'
let g:vimtex_view_method='zathura'
let g:vimtex_fold_enabled=1
let g:vimtex_quickfix_mode=0
let g:vimtex_compiler_latexmk = {
    \ 'build_dir' : 'outputs',
    \ 'options' : [
    \     '-pdf',
    \     '-pdflatex="xelatex --shell-escape %O %S"',
    \     '-verbose',
    \     '-file-line-error',
    \     '-synctex=1',
    \     '-interaction=nonstopmode',
    \ ]
\ }
"}}}

" Vim-conda {{{
let g:UltiSnipsUsePythonVersion = 2
let g:conda_startup_msg_suppress = 1
let g:conda_startup_wrn_suppress = 1
if !has("gui_running")
    command! CondaChangeEnv source ~/.vim/pack/plugins/opt/vim-conda/plugin/vim-conda.vim | CondaChangeEnv
endif
" }}}

" VViki {{{
let g:vviki_conceal_links = 1
let g:vviki_links_include_ext = 1
let g:vviki_visual_link_creation = 1
let g:vviki_root = "/mnt/c/Users/jj/Shared/wiki"
" }}}

" Undotree {{{
let g:undotree_SetFocusWhenToggle = 1
command! -nargs=0 Undotree UndotreeToggle
" }}}

" Fugitive {{{
if has("autocmd")
    augroup Fugitive
        autocmd!
        autocmd BufReadPost fugitive://* set bufhidden=delete
    augroup END
endif
" }}}

" Context {{{
let g:context_highlight_normal = 'Normal'
let g:context_highlight_border = 'Comment'
let g:context_highlight_tag    = '<hide>'
" }}}

" Ack {{{
let g:ackprg = 'rg --vimgrep --type-not sql' "Use rg instead of ack
let g:ack_apply_qmappings = 0
let g:ack_apply_lmappings = 0
" }}}

" Fzf {{{
" set rtp+=~/.fzf
set rtp+=/opt/homebrew/opt/fzf
command! -bang -nargs=* RgNoFile call fzf#vim#grep("rg --column --line-number --no-heading --color=always --smart-case ".shellescape(<q-args>), 1, fzf#vim#with_preview({'options': '--delimiter : --nth 4..'}), <bang>0)
command! -bang -nargs=* RgNoFileGitOnly call fzf#vim#grep('git ls-files | xargs rg --column --line-number --no-heading --color=always --smart-case '.shellescape(<q-args>), 1, fzf#vim#with_preview({'options': '--delimiter : --nth 4..'}), <bang>0)


" }}}

" CoC {{{
" nmap <script> <Plug>(unimpaired-toggle)H  :CocCommand document.toggleInlayHint<CR>
source ~/.vim/coc-config.vim
" }}}
endif
" }}}

"Miscellaneous Functions {{{
if !exists('g:vscode')
" Visual Set Search {{{
function! VSetSearch() abort
    let temp = @s
    norm! gv"sy
    let @/ = '\V\C'.substitute(escape(@s, '/\'), '\n', '\\n', 'g')
    let @/ = trim(@/, '\n', 2)
    call histadd("/", @/)
    let @s = temp
    set hlsearch
endfunction
" }}}

function! DeleteBuffer(force) abort
    let l:current_buffer = bufnr('%')
    bprev
    try
        execute "bd".(a:force ? "! " : " ").l:current_buffer
    catch
        bnext
		echohl ErrorMsg
        echo "No write since last change (add ! to override)"
        echohl None
    endtry
endfunction

" Set tabstop, softtabstop and shiftwidth to the same value{{{
function! Stab(...) abort
    let l:tabstop = 1 * get(a:, 1, '')
    if l:tabstop == ''
        let s:str = 'set tabstop = softtabstop = shiftwidth = '
        let l:tabstop = 1 * input(s:str)
    endif

    if l:tabstop > 0
        let &l:sts = l:tabstop
        let &l:ts = l:tabstop
        let &l:sw = l:tabstop
    endif
    echon "\r\r"
    call SummarizeTabs()
endfunction

function! SummarizeTabs() abort
    try
        echohl ModeMsg
        echon 'tabstop='.&l:ts
        echon ' shiftwidth='.&l:sw
        echon ' softtabstop='.&l:sts
        if &l:et
            echon ' expandtab'
        else
            echon ' noexpandtab'
        endif
    finally
        echohl None
    endtry
endfunction
" }}}

" DiffAll {{{
function DiffAll()
    diffoff!
    let l:tabnr = tabpagenr()
    for window in getwininfo()
        " Ignore window if not open in current tab
        if window.tabnr !=? l:tabnr
            continue
        endif

        " Ignore window if it's a quickfix, locationlist or terminal window
        if window.quickfix || window.loclist || window.terminal
            continue
        endif

        " Ignore window if it's a help or netrw
        let l:filetype = getbufvar(window.bufnr, '&filetype')
        if index(["help", "netrw"], l:filetype) >=0
            continue
        endif

        " Ignore window if it's any form of fugitive window
        if stridx(l:filetype, "fugitive") >= 0
            continue
        endif

        " Call diffthis on all remaining windows
        call win_execute(window.winid, 'diffthis')
    endfor
endfunction
" }}}

" Window Swap functions {{{
function ApplyWindow(WinNum)
    if a:WinNum
        let l:targetWinId = win_getid(a:WinNum)
        let l:currentView = winsaveview()
        call win_execute(l:targetWinId, 'buf'.bufnr()." | call winrestview(l:currentView)")
    endif
endfunction

function GetWindow(WinNum)
    if a:WinNum
        let l:targetWinId = win_getid(a:WinNum)
        let l:targetBufNum = winbufnr(a:WinNum)
        call win_execute(l:targetWinId, 'let l:targetView = winsaveview()')
        call execute('buf'.l:targetBufNum." | call winrestview(l:targetView)")
    endif
endfunction

function MoveWindow(WinNum)
    if a:WinNum
        let l:targetWinId = win_getid(a:WinNum)
        let l:targetBufNum = winbufnr(a:WinNum)

        call win_execute(l:targetWinId, 'let l:targetView = winsaveview()')
        call win_execute(l:targetWinId, 'q')
        call execute('buf'.l:targetBufNum." | call winrestview(l:targetView)")
    endif
endfunction

function ExchangeWindows(WinNum)
    if a:WinNum
        let l:targetWinId = win_getid(a:WinNum)
        let l:targetBufNum = winbufnr(a:WinNum)
        let l:currentView = winsaveview()

        call win_execute(l:targetWinId, 'let l:targetView = winsaveview()')
        call win_execute(l:targetWinId, 'buf'.bufnr()." | call winrestview(l:currentView)")
        call execute('buf'.l:targetBufNum." | call winrestview(l:targetView)")
    endif
endfunction

" command! -nargs=0 AI call Claude()
command! -nargs=0 OpenLegier call OpenLegier()
command! -nargs=0 KillTerms  windo call term_sendkeys(bufnr('%'), '') 
command! -nargs=0 RefreshLegier call RefreshLegier()
command! -nargs=0 UmaRefresh call RefreshUma()
command! -nargs=0 UmaOpen call OpenUma()
function OpenLegier()
    tabnew
    call term_start('zsh -c "cd /Users/jeremy/Projects/legier-ui/ && npm run dev -- --host"', {"term_name":"frontend", "curwin": 1})
    " call term_start('zsh -c "cd /Users/jeremy/Projects/legier/ && go run"', {"term_name":"go run", "vertical": 1})
    call term_start('zsh -c "cd /Users/jeremy/Projects/legier/ && air"', {"term_name":"air", "vertical": 1})
    " call term_start('zsh -c "cd /Users/jeremy/Projects/legier/ && make pg"', {"term_name":"Prometheus & Grafana", "vertical": 0})
    wincmd t
    call term_start('zsh -c "cd /Users/jeremy/Projects/legier/ && make n"', {"term_name":"ngrok", "vertical": 0})
endfunction
function RefreshLegier()
    KillTerms
    OpenLegier
    tabprevious
    windo bd
endfunction
function OpenUma()
    tabnew
    call term_start('zsh -c "cd /Users/jeremy/Projects/django-backend/ && make up"', {"term_name":"django-backend", "curwin": 1})
    " call term_start('zsh -c "cd /Users/jeremy/Projects/django-backend/ && make build && make up"', {"term_name":"django-backend", "curwin": 1})
    call term_start('zsh -c "cd /Users/jeremy/Projects/uma/ && air"', {"term_name":"uma", "vertical": 1})
    call term_start('zsh -c "cd /Users/jeremy/Projects/next-uma/ && npm run dev"', {"term_name":"next-uma", "vertical": 0})
    wincmd t
    call term_start('zsh -c "cd /Users/jeremy/Projects/next-web/ && npm run dev"', {"term_name":"next-web", "vertical": 0})
endfunction
function RefreshUma()
    KillTerms
    call OpenUma()
    tabprevious
    windo bd
endfunction
endif
" }}}
" }}}
"

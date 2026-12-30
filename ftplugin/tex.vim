setlocal foldmethod=expr
nnoremap <buffer> <C-f> <Cmd>silent exec '!inkscape-figures edit "'.b:vimtex.root.'/figures/" > /dev/null 2>&1 &'<CR><CR>:redraw!<CR>
autocmd BufUnload <buffer> VimtexClean
command! -nargs=1 Screenshot call Screenshot(<args>)
command! -nargs=1 Inkscape call Inkscape(<args>)


" inoremap <buffer> <C-s> <Esc>: silent exec '.!inkscape-figures screenshot "'.getline('.').'" "'.b:vimtex.root.'/screenshots/"'<CR><CR>:w<CR>
" inoremap <buffer> <C-f> <C-G>u<Esc>: silent exec '.!inkscape-figures create-simple "'.getline('.').'" "'.b:vimtex.root.'/figures/"'<CR><CR>:w<CR>
" inoremap <buffer> <C-q> <C-G>u<Esc>: silent exec '.!inkscape-figures create "'.getline('.').'" "'.b:vimtex.root.'/figures/"'<CR><CR>:w<CR>

" Embed Screenshot {{{
function! Screenshot(name) abort
    silent execute '.!inkscape-figures screenshot "'.a:name.'" "'.b:vimtex.root.'/screenshots/"'
    write
endfunction
"}}}

" Embed Inkscape Diagram {{{
function! Inkscape(name) abort
    silent execute '.!inkscape-figures create-simple "'.a:name.'" "'.b:vimtex.root.'/figures/"'
    write
endfunction
" }}}

setlocal foldexpr=AsciidocFold()
setlocal foldmethod=expr
nnoremap <buffer> <leader>o <Cmd>w\|!clear; xdg-open %<cr><cr>
nnoremap <buffer> <leader>r <Cmd>w\|!clear; asciidoctor -D /tmp % && xdg-open /tmp/%:t:r.html<cr>
command! -nargs=1 Screenshot call SaveImage(<args>)
nnoremap <leader>i <Cmd>Screenshot ""<Left>
" inoremap <C-s> <C-O>:Screenshot ""<Left>

" Saves a screenshot image to a screenshots directory {{{
function SaveImage(file) abort
    let dirName = "Screenshots/"
    let filename = a:file.".png"
    silent execute "!mkdir -p ./Screenshots"
    silent execute "!powershell.exe \"(gcb -Format Image).save(\\\"".dirName.filename."\\\")\" &"
    redraw!
    execute "norm iimage:".filename."[]"
    write
endfunction
"}}}

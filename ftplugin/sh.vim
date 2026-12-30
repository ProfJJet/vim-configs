nnoremap <buffer> <leader>r <Cmd>w\|!clear; ./%<cr>
nnoremap <buffer> <leader>j <Cmd>w\|call RunBash()<cr>

" Run Bash {{{
function! RunBash() abort
    let name = "run_".expand("%:t")
    let cmd = expand("%:p")
    call codeOutput#RunCode(name, cmd)
endfunction
" }}}

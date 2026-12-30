setlocal foldmethod=indent
setlocal cc=72,79
nnoremap <buffer> <leader>r <Cmd>w\|!clear; python3 %<cr>
nnoremap <buffer> <leader>j <Cmd>w\|call RunPython()<cr>

" Run Python {{{
function! RunPython() abort
    let name = "run_".expand("%:t")
    let cmd = "python3 ".expand("%:p")
    let cmd = codeOutput#CheckRemote(cmd)
    call codeOutput#RunCode(name, cmd)
endfunction
" }}}

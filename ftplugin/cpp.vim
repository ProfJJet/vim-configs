setlocal foldmethod=syntax
nnoremap <buffer> <leader>m <Cmd>w\|call MakeCpp()<cr>
nnoremap <buffer> <leader>M <Cmd>silent! bdelete! make_output <cr>
nnoremap <buffer> <leader>j <Cmd>w\|call RunCpp()<cr>

" Run Cpp {{{
function! RunCpp() abort
    let name = "run_".expand("%:t")
    if expand('%:e') =~? '\v^h%(pp|h|\+\+|xx)?$'
        let filepath = expand("%:p:r")."cpp"
    else
        let filepath = expand("%:p")
    endif
    let cmd = "bash -c \"g++ ".filepath." -o ".expand("%:r")." && ./".expand("%:r")."\""
    call codeOutput#RunCode(name, cmd)
endfunction
" }}}

" Make Java {{{
function! MakeCpp() abort
    let cmd = "bash -c \"make && bash -c \\\"clear; make run\\\"\""
    let name = "make_output"
    call codeOutput#RunCode(name, cmd)
endfunction
" }}}

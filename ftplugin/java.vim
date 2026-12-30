nnoremap <buffer> <leader>r <Cmd>w\|!clear; javac % && java %:r<cr>
nnoremap <buffer> <leader>j <Cmd>w\|call RunJava()<cr>
nnoremap <buffer> <leader>m <Cmd>w\|call MakeJava()<cr>
nnoremap <buffer> <leader>M <Cmd>silent! bdelete! make_output <cr>

" Run Java {{{
function! RunJava() abort
    let name = "run_".expand("%:t")
    if expand("%:h") ==# "src"
        let cmd = "bash -c \"javac -d bin/ -cp bin ".expand("%")." && java -cp bin ".expand("%:t:r")."\""
    else
        let cmd = "bash -c \"javac ".expand("%")." && java ".expand("%:r")."\""
    endif
    call codeOutput#RunCode(name, cmd)
endfunction
" }}}

" Make Java {{{
function! MakeJava() abort
    let cmd = "bash -c \"make && bash -c \\\"clear; make run\\\"\""
    let name = "make_output"
    call codeOutput#RunCode(name, cmd)
endfunction
" }}}

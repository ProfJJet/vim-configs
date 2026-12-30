setlocal shiftwidth=4 softtabstop=4 tabstop=4 noexpandtab
nnoremap <buffer> <leader>j <Cmd>w\|call RunGo()<cr>
nnoremap <buffer> <leader>d <Cmd>!go fmt %<CR>

" Run Go {{{
function! RunGo() abort
    let name = "run_".expand("%:t")
    let cmd = "go run ".expand("%:p")
    call codeOutput#RunCode(name, cmd)
endfunction
" }}}

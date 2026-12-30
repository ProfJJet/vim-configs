" Run Code {{{
" Creates output window and runs cmd in it
function! codeOutput#RunCode(name, cmd, horizontal=1) abort
    let winNum = bufwinnr(a:name)
    let curWin = bufwinnr(expand("%"))
    if winNum > 0
        execute winNum."wincmd w"
        buffer #
        execute "silent! bdelete! ".a:name
        if has('nvim')
            call termopen(a:cmd, {"name": a:name})
        else
            call term_start(a:cmd, {"term_name": a:name, "curwin":1})
        endif
    else
        execute "silent! bdelete! ".a:name
        if has('nvim')
            a:horizontal ? new : vnew
            call termopen(a:cmd, {"name": a:name})
        else
            call term_start(a:cmd, {"term_name": a:name, a:0 >= 1 ? a:1 : "vertical":!a:horizontal})
        endif
    endif
    execute curWin."wincmd w"
endfunction
" }}}

" Close Output {{{
" Creates output window and runs cmd in it
function! codeOutput#Close() abort
    let name = "run_".expand("%:t")
    execute "silent! bdelete! ".name
endfunction
" }}}

" Check Remote {{{
function! codeOutput#CheckRemote(cmd) abort
    let string = expand("%:p")
    if  string[:6] ==# "sftp://"
        let host = matchstr(string[7:], '[^/]*')
        let path = matchstr(string[7:], '[^/]*\zs.*')
        let cmd = substitute(a:cmd, expand("%:p"), "~".path, "g")
        let cmd = "ssh -t ".host." '".cmd."'"
        return "bash -c \"".cmd."\""
    else
        return a:cmd
    endif
endfunction
" }}}

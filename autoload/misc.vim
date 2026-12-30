function! misc#SetupCommandAlias(from, to) abort
    " Set alias only at the start of the a :command
    exec 'cnoreabbrev <expr> '.a:from
        \ .' ((getcmdtype() is# ":" && getcmdline() is# "'.a:from.'")'
        \ .'? ("'.a:to.'") : ("'.a:from.'"))'
endfun

function! misc#SetupExAlias(from, to) abort
    " Set alias anywhere in :command
    exec 'cnoreabbrev <expr> '.a:from
        \ .' ((getcmdtype() is# ":")? ("'.a:to.'") : ("'.a:from.'"))'
endfun

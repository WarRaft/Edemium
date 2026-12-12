function CodeGen_StringChecksum takes string in returns integer
    integer i = 0
    integer l = StringLength(in)
    integer t = 0
    integer o = 0
    loop
        exitwhen i >= l
        t = CodeGen_Decode(SubString(in, i, i + 1))
        o = o + t
        i = i + 1
    endloop
    return o
endfunction

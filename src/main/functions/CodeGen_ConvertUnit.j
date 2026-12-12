function CodeGen_ConvertUnit takes integer id returns integer
    integer i = 1
    loop
        exitwhen i > udg_SaveLoad_HeroCount
        if id == udg_SaveLoad_Hero[i] then
            return i
        endif
        i = i + 1
    endloop
    return 0
endfunction

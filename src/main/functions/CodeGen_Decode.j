function CodeGen_StrPos takes string s returns integer
    integer i = 0
    loop
        exitwhen i > udg_SaveLoad_Base
        if s == SubString(udg_SaveLoad_Alphabet, i, i + 1) then
            return i
        endif
        i = i + 1
    endloop
    return-1
endfunction

function CodeGen_Decode takes string s returns integer
    integer a = 0
    loop
        exitwhen StringLength(s) == 1
        a = a * udg_SaveLoad_Base + udg_SaveLoad_Base * CodeGen_StrPos(SubString(s, 0, 1))
        s = SubString(s, 1, 99)
    endloop
    return a + CodeGen_StrPos(s)
endfunction

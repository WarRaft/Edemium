function CodeGen_Encode takes integer i returns string
    integer b
    string s = ""
    if i <= udg_SaveLoad_Base then
        return SubString(udg_SaveLoad_Alphabet, i, i + 1)
    endif
    loop
        exitwhen i <= 0
        b = i - i / udg_SaveLoad_Base * udg_SaveLoad_Base
        s = SubString(udg_SaveLoad_Alphabet, b, b + 1) + s
        i = i / udg_SaveLoad_Base
    endloop
    return s
endfunction

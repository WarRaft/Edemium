function CodeGen_Strip takes string s returns string
    integer i = 0
    integer x = StringLength(s)
    string out = ""
    string a = ""
    loop
        exitwhen i >= x
        a = SubString(s, i, i + 1)
        if a != udg_SaveLoad_SeperationChar then
            out = out + a
        endif
        i = i + 1
    endloop
    return out
endfunction

function CodeGen_Load takes string s
    string str = CodeGen_Strip(s)
    string tmp = ""
    string c = ""
    integer x = 0
    integer i = 1
    integer l = 0
    integer j = 1
    integer f = 0
    boolean b = true
    udg_SaveLoad_Valid = false
    if udg_SaveLoad_Security then
        loop
            exitwhen i > 3
            if CodeGen_Decode(SubString(str, 0, i)) == CodeGen_StringChecksum(SubString(str, i, 999)) then
                udg_SaveLoad_Valid = true
                str = SubString(str, i, 999)
                i = 4
            endif
            i = i + 1
        endloop
    endif
    if not udg_SaveLoad_Valid then
        udg_SaveLoad_Error = "Invalid Code"
        return
    endif
    i = 0
    l = StringLength(str)
    if udg_SaveLoad_CheckName then
        c = CodeGen_Encode(CodeGen_StringChecksum(GetPlayerName(GetTriggerPlayer())))
        i = StringLength(c)
        if c != SubString(str, l - i, i) then
            udg_SaveLoad_Valid = false
            udg_SaveLoad_Error = "Wrong username"
            return
        endif
        l = l - i
    endif
    i = 0
    loop
        exitwhen i >= l
        tmp = SubString(str, i, i + 1)
        b = true
        f = 0
        j = 1
        loop
            exitwhen f >= udg_SaveLoad_MaxValue
            if tmp == udg_SaveLoad_Char[f] then
                j = f + 2
                udg_Load[x] = CodeGen_Decode(SubString(str, i + 1, i + j))
                b = false
                f = udg_SaveLoad_MaxValue
            endif
            f = f + 1
        endloop
        if b then
            udg_Load[x] = CodeGen_Decode(tmp)
        endif
        i = i + j
        x = x + 1
    endloop
    udg_SaveLoad_Valid = true
endfunction

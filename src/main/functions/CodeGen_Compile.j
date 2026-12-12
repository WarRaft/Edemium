function CodeGen_SaveToDisk takes string loadcode, string filename
    PreloadGenClear()
    PreloadGenStart()
    Preload(loadcode)
    PreloadGenEnd(filename)
    ClearSelection()
endfunction

function CodeGen_Color takes string char returns string
    integer i = 0
    integer l = StringLength(udg_SaveLoad_Full)
    string x = ""
    loop
        exitwhen i >= l
        x = SubString(udg_SaveLoad_Full, i, i + 1)
        if char == x then
            if x == "0"or S2I(x) > 0 then
                return udg_SaveLoad_Number + char
            elseif StringCase(x, false) == x then
                return udg_SaveLoad_Lower + char
            elseif StringCase(x, true) == x then
                return udg_SaveLoad_Upper + char
            endif
        endif
        i = i + 1
    endloop
    return char
endfunction

function CodeGen_Format takes string s returns string
    integer i = 0
    integer x = StringLength(s)
    integer j = 1
    string s2 = ""
    loop
        exitwhen i >= x
        s2 = s2 + CodeGen_Color(SubString(s, i, i + 1))
        if j >= udg_SaveLoad_HyphenSpace and i != x - 1 then
            j = 0
            s2 = s2 + udg_SaveLoad_SeperationChar
        endif
        j = j + 1
        i = i + 1
    endloop
    return s2
endfunction

function CodeGen_Compile returns string
    integer i = 0
    integer j = 0
    string out = ""
    string x = ""
    loop
        exitwhen i > udg_SaveCount
        x = CodeGen_Encode(udg_Save[i])
        j = StringLength(x)
        if j > 1 then
            out = out + udg_SaveLoad_Char[j - 1]
        endif
        out = out + x
        i = i + 1
    endloop
    if udg_SaveLoad_CheckName then
        out = out + CodeGen_Encode(CodeGen_StringChecksum(GetPlayerName(GetTriggerPlayer())))
    endif
    if udg_SaveLoad_Security then
        out = CodeGen_Encode(CodeGen_StringChecksum(out)) + out
    endif
    if udg_SaveLoad_SaveToDisk and GetLocalPlayer() == GetTriggerPlayer() then
        CodeGen_SaveToDisk(out, udg_SaveLoad_Directory + "\\" + udg_SaveLoad_Filename)
    endif
    return CodeGen_Format(out)
endfunction

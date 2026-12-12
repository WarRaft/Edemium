trigger gg_trg_CodeGen_Init = null

function CodeGen_Init
    integer i = 1
    integer b = udg_SaveLoad_Base
    integer m = udg_SaveLoad_MaxValue
    loop
        exitwhen i >= udg_SaveLoad_MaxValue
        udg_SaveLoad_Char[i] = SubString(udg_SaveLoad_Alphabet, i, i + 1)
        i = i + 1
    endloop
    udg_SaveLoad_Alphabet = SubString(udg_SaveLoad_Alphabet, 0, 1) + SubString(udg_SaveLoad_Alphabet, m + 1, b)
    udg_SaveLoad_Base = b - m
endfunction

function Trig_CodeGen_Init_Actions
    udg_SaveLoad_SaveToDisk = true
    udg_SaveLoad_Directory = "Edemium"
    udg_SaveLoad_Filename = ""
    udg_SaveLoad_Alphabet = "abcdefghkmnopqrstuvwxyzABCDEFGHJKLMNOPQRSTUVWXYZ0123456789"
    udg_SaveLoad_CheckName = true
    udg_SaveLoad_Security = true
    udg_SaveLoad_HyphenSpace = 4
    udg_SaveLoad_SeperationChar = ""
    udg_SaveLoad_Lower = ""
    udg_SaveLoad_Number = ""
    udg_SaveLoad_Upper = ""
    udg_SaveLoad_MaxValue = 6
    udg_SaveLoad_Hero[0] = 0x48303030
    udg_SaveLoad_HeroCount = 0
    udg_SaveLoad_Item[0] = GetItemTypeId(null)
    udg_SaveLoad_Item[1] = 0x49303347
    udg_SaveLoad_Item[2] = 0x49303344
    udg_SaveLoad_Item[3] = 0x49303341
    udg_SaveLoad_Item[4] = 0x4930334A
    udg_SaveLoad_Item[5] = 0x49303346
    udg_SaveLoad_Item[6] = 0x49303343
    udg_SaveLoad_Item[7] = 0x49303339
    udg_SaveLoad_Item[8] = 0x49303349
    udg_SaveLoad_Item[9] = 0x49303345
    udg_SaveLoad_Item[10] = 0x49303342
    udg_SaveLoad_Item[11] = 0x49303338
    udg_SaveLoad_Item[12] = 0x49303348
    udg_SaveLoad_Item[13] = 0x4930304C
    udg_SaveLoad_ItemCount = 13
    udg_SaveLoad_Full = udg_SaveLoad_Alphabet
    udg_SaveLoad_Error = ""
    udg_SaveLoad_Base = StringLength(udg_SaveLoad_Alphabet)
    udg_SaveLoad_Char[0] = ""
    udg_Load[0] = 0
    udg_LoadCount = 0
    CodeGen_Init()
endfunction

function InitTrig_CodeGen_Init
    gg_trg_CodeGen_Init = CreateTrigger()
    TriggerAddAction(gg_trg_CodeGen_Init, function Trig_CodeGen_Init_Actions)
endfunction

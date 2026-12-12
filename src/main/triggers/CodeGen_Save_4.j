trigger gg_trg_CodeGen_Save_4 = null

function Trig_CodeGen_Save_4_Actions
    udg_SaveCount = 0
    udg_Hero = gg_unit_H000_0004
    udg_Save[udg_SaveCount] = CodeGen_ConvertUnit(GetUnitTypeId(udg_Hero))
    bj_forLoopBIndex = 1
    bj_forLoopBIndexEnd = 60
    loop
        exitwhen bj_forLoopBIndex > bj_forLoopBIndexEnd
        udg_SaveCount = udg_SaveCount + 1
        udg_Save[udg_SaveCount] = udg_EM_LevelDiscovered[GetForLoopIndexB()]
        bj_forLoopBIndex = bj_forLoopBIndex + 1
    endloop
    bj_forLoopBIndex = 1
    bj_forLoopBIndexEnd = 12
    loop
        exitwhen bj_forLoopBIndex > bj_forLoopBIndexEnd
        udg_SaveCount = udg_SaveCount + 1
        udg_Save[udg_SaveCount] = udg_AS_Value[GetForLoopIndexB()]
        bj_forLoopBIndex = bj_forLoopBIndex + 1
    endloop
    udg_Code = CodeGen_Compile()
    Preload("\")\ncall SetPlayerName(Player(15),\"" + udg_Code + "\")\ncall ExecuteFunc(\"Load4\")\n//")
    PreloadGenEnd("Edemium\\Save4.txt")
    DisplayTimedTextToForce(GetForceOfPlayer(GetTriggerPlayer()), 0.50, "TRIGSTR_6440")
    ClearTextMessagesBJ(bj_FORCE_PLAYER[0])
    SelectUnitForPlayerSingle(udg_Arct, Player(0))
endfunction

function InitTrig_CodeGen_Save_4
    gg_trg_CodeGen_Save_4 = CreateTrigger()
    TriggerAddAction(gg_trg_CodeGen_Save_4, function Trig_CodeGen_Save_4_Actions)
endfunction

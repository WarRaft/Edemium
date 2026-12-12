string udg_ImportCode4
trigger gg_trg_CodeGen_Load_4 = null

function Trig_CodeGen_Load_4_Actions
    udg_Code = udg_ImportCode4
    CodeGen_Load(udg_Code)
    if not udg_SaveLoad_Valid then
        return
    endif
    udg_LoadCount = 0
    udg_Hero = gg_unit_H000_0004
    bj_forLoopBIndex = 1
    bj_forLoopBIndexEnd = 60
    loop
        exitwhen bj_forLoopBIndex > bj_forLoopBIndexEnd
        udg_LoadCount = udg_LoadCount + 1
        udg_EM_LevelDiscovered[bj_forLoopBIndex] = udg_Load[udg_LoadCount]
        bj_forLoopBIndex = bj_forLoopBIndex + 1
    endloop
    bj_forLoopBIndex = 1
    bj_forLoopBIndexEnd = 12
    loop
        exitwhen bj_forLoopBIndex > bj_forLoopBIndexEnd
        udg_LoadCount = udg_LoadCount + 1
        udg_AS_Value[bj_forLoopBIndex] = udg_Load[udg_LoadCount]
        bj_forLoopBIndex = bj_forLoopBIndex + 1
    endloop
    ConditionalTriggerExecute(gg_trg_CodeGen_Other)
    udg_LoadSucces = true
    ClearTextMessagesBJ(bj_FORCE_ALL_PLAYERS)
    DestroyTrigger(GetTriggeringTrigger())
endfunction

function InitTrig_CodeGen_Load_4
    gg_trg_CodeGen_Load_4 = CreateTrigger()
    TriggerAddAction(gg_trg_CodeGen_Load_4, function Trig_CodeGen_Load_4_Actions)
endfunction

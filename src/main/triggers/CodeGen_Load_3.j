string udg_ImportCode3
trigger gg_trg_CodeGen_Load_3 = null

function Trig_CodeGen_Load_3_Actions
    udg_Code = udg_ImportCode3
    CodeGen_Load(udg_Code)
    if not udg_SaveLoad_Valid then
        return
    endif
    udg_LoadCount = 0
    udg_Hero = gg_unit_H000_0004
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = 60
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        udg_LoadCount = udg_LoadCount + 1
        udg_EM_LevelCV[GetForLoopIndexA()] = udg_Load[udg_LoadCount]
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
    ConditionalTriggerExecute(gg_trg_CodeGen_Load_4)
    DestroyTrigger(GetTriggeringTrigger())
endfunction

function InitTrig_CodeGen_Load_3
    gg_trg_CodeGen_Load_3 = CreateTrigger()
    TriggerAddAction(gg_trg_CodeGen_Load_3, function Trig_CodeGen_Load_3_Actions)
endfunction

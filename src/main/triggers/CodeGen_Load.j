string udg_ImportCode1
trigger gg_trg_CodeGen_Load = null

function Trig_CodeGen_Load_Actions
    udg_Code = udg_ImportCode1
    CodeGen_Load(udg_Code)
    if not udg_SaveLoad_Valid then
        return
    endif
    udg_LoadCount = 0
    udg_Hero = gg_unit_H000_0004
    udg_LoadCount = udg_LoadCount + 1
    DisableTrigger(gg_trg_Hero_Levelup)
    SetHeroLevelBJ(udg_Hero, udg_Load[udg_LoadCount], false)
    EnableTrigger(gg_trg_Hero_Levelup)
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = 3
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        udg_LoadCount = udg_LoadCount + 1
        udg_AugmentLevel[GetForLoopIndexA()] = udg_Load[udg_LoadCount]
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = 20
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        udg_LoadCount = udg_LoadCount + 1
        udg_SecretUnlocked[GetForLoopIndexA()] = udg_Load[udg_LoadCount]
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
    udg_LoadCount = udg_LoadCount + 1
    udg_TierUnlocked = udg_Load[udg_LoadCount]
    udg_LoadCount = udg_LoadCount + 1
    SetPlayerStateBJ(GetTriggerPlayer(), PLAYER_STATE_RESOURCE_GOLD, udg_Load[udg_LoadCount])
    udg_LoadCount = udg_LoadCount + 1
    SetPlayerStateBJ(GetTriggerPlayer(), PLAYER_STATE_RESOURCE_FOOD_USED, udg_Load[udg_LoadCount])
    udg_LoadCount = udg_LoadCount + 1
    udg_AS_Points = udg_Load[udg_LoadCount]
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = 9
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        udg_LoadCount = udg_LoadCount + 1
        udg_CC_Ingredient[GetForLoopIndexA()] = udg_Load[udg_LoadCount]
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = 20
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        udg_LoadCount = udg_LoadCount + 1
        udg_ART[GetForLoopIndexA()] = udg_Load[udg_LoadCount]
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
    ConditionalTriggerExecute(gg_trg_CodeGen_Load_2)
    DestroyTrigger(GetTriggeringTrigger())
endfunction

function InitTrig_CodeGen_Load
    gg_trg_CodeGen_Load = CreateTrigger()
    TriggerAddAction(gg_trg_CodeGen_Load, function Trig_CodeGen_Load_Actions)
endfunction

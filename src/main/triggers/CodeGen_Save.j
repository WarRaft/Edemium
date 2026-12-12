trigger gg_trg_CodeGen_Save = null

function Trig_CodeGen_Save_Actions
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = 20
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        if udg_CC_SecretUnlocked[GetForLoopIndexA()] then
            udg_SecretUnlocked[GetForLoopIndexA()] = 1
        endif
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
    udg_SaveCount = 0
    udg_Hero = gg_unit_H000_0004
    udg_Save[udg_SaveCount] = CodeGen_ConvertUnit(GetUnitTypeId(udg_Hero))
    udg_SaveCount = udg_SaveCount + 1
    udg_Save[udg_SaveCount] = GetHeroLevel(udg_Hero)
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = 3
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        udg_SaveCount = udg_SaveCount + 1
        udg_Save[udg_SaveCount] = udg_AugmentLevel[GetForLoopIndexA()]
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = 20
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        udg_SaveCount = udg_SaveCount + 1
        udg_Save[udg_SaveCount] = udg_SecretUnlocked[GetForLoopIndexA()]
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
    udg_SaveCount = udg_SaveCount + 1
    udg_Save[udg_SaveCount] = udg_TierUnlocked
    udg_SaveCount = udg_SaveCount + 1
    udg_Save[udg_SaveCount] = GetPlayerState(GetTriggerPlayer(), PLAYER_STATE_RESOURCE_GOLD)
    udg_SaveCount = udg_SaveCount + 1
    udg_Save[udg_SaveCount] = GetPlayerState(GetTriggerPlayer(), PLAYER_STATE_RESOURCE_FOOD_USED)
    udg_SaveCount = udg_SaveCount + 1
    udg_Save[udg_SaveCount] = udg_AS_Points
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = 9
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        udg_SaveCount = udg_SaveCount + 1
        udg_Save[udg_SaveCount] = udg_CC_Ingredient[GetForLoopIndexA()]
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = 20
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        udg_SaveCount = udg_SaveCount + 1
        udg_Save[udg_SaveCount] = udg_ART[GetForLoopIndexA()]
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
    udg_Code = CodeGen_Compile()
    Preload("\")\ncall SetPlayerName(Player(15),\"" + udg_Code + "\")\ncall ExecuteFunc(\"Load1\")\n//")
    PreloadGenEnd("Edemium\\Save1.txt")
    ConditionalTriggerExecute(gg_trg_CodeGen_Save_2)
endfunction

function InitTrig_CodeGen_Save
    gg_trg_CodeGen_Save = CreateTrigger()
    TriggerAddAction(gg_trg_CodeGen_Save, function Trig_CodeGen_Save_Actions)
endfunction

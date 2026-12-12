item udg_Item = null
trigger gg_trg_CodeGen_Save_2 = null

function CodeGen_ConvertItem takes integer id returns integer
    integer i = 1
    loop
        exitwhen i > udg_SaveLoad_ItemCount
        if id == udg_SaveLoad_Item[i] then
            return i
        endif
        i = i + 1
    endloop
    return 0
endfunction

function Trig_CodeGen_Save_2_Actions
    udg_SaveCount = 0
    udg_Hero = gg_unit_H000_0004
    udg_Save[udg_SaveCount] = CodeGen_ConvertUnit(GetUnitTypeId(udg_Hero))
    udg_SaveCount = udg_SaveCount + 1
    udg_Save[udg_SaveCount] = GetPlayerState(GetTriggerPlayer(), PLAYER_STATE_RESOURCE_LUMBER)
    udg_SaveCount = udg_SaveCount + 1
    udg_Save[udg_SaveCount] = GetHeroXP(udg_Hero)
    udg_SaveCount = udg_SaveCount + 1
    udg_Save[udg_SaveCount] = udg_QG_QuestCompleted
    bj_forLoopBIndex = 1
    bj_forLoopBIndexEnd = 12
    loop
        exitwhen bj_forLoopBIndex > bj_forLoopBIndexEnd
        udg_SaveCount = udg_SaveCount + 1
        udg_Save[udg_SaveCount] = udg_AS_AbilityLVL[GetForLoopIndexB()]
        bj_forLoopBIndex = bj_forLoopBIndex + 1
    endloop
    bj_forLoopBIndex = 1
    bj_forLoopBIndexEnd = 12
    loop
        exitwhen bj_forLoopBIndex > bj_forLoopBIndexEnd
        udg_SaveCount = udg_SaveCount + 1
        udg_Save[udg_SaveCount] = udg_AS_AbilityEXP[GetForLoopIndexB()]
        bj_forLoopBIndex = bj_forLoopBIndex + 1
    endloop
    bj_forLoopBIndex = 1
    bj_forLoopBIndexEnd = 12
    loop
        exitwhen bj_forLoopBIndex > bj_forLoopBIndexEnd
        udg_SaveCount = udg_SaveCount + 1
        udg_Save[udg_SaveCount] = udg_AS_AbilityStudied[GetForLoopIndexB()]
        bj_forLoopBIndex = bj_forLoopBIndex + 1
    endloop
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = 4
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        udg_SaveCount = udg_SaveCount + 1
        udg_Item = UnitItemInSlotBJ(udg_Hero, GetForLoopIndexA())
        udg_Save[udg_SaveCount] = CodeGen_ConvertItem(GetItemTypeId(udg_Item))
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = 4
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        udg_SaveCount = udg_SaveCount + 1
        udg_Save[udg_SaveCount] = GetItemUserData(UnitItemInSlotBJ(udg_Hero, GetForLoopIndexA()))
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
    udg_SaveCount = udg_SaveCount + 1
    udg_Save[udg_SaveCount] = udg_EM_TargetCV
    udg_Code = CodeGen_Compile()
    Preload("\")\ncall SetPlayerName(Player(15),\"" + udg_Code + "\")\ncall ExecuteFunc(\"Load2\")\n//")
    PreloadGenEnd("Edemium\\Save2.txt")
    ConditionalTriggerExecute(gg_trg_CodeGen_Save_3)
endfunction

function InitTrig_CodeGen_Save_2
    gg_trg_CodeGen_Save_2 = CreateTrigger()
    TriggerAddAction(gg_trg_CodeGen_Save_2, function Trig_CodeGen_Save_2_Actions)
endfunction

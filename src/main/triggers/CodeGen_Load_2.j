item array udg_LoadedItem
string udg_ImportCode2
trigger gg_trg_CodeGen_Load_2 = null

function Trig_CodeGen_Load_2_Actions
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = 4
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        RemoveItem(UnitItemInSlotBJ(udg_Arct, GetForLoopIndexA()))
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
    udg_Code = udg_ImportCode2
    CodeGen_Load(udg_Code)
    if not udg_SaveLoad_Valid then
        return
    endif
    udg_LoadCount = 0
    udg_Hero = gg_unit_H000_0004
    udg_LoadCount = udg_LoadCount + 1
    SetPlayerStateBJ(GetTriggerPlayer(), PLAYER_STATE_RESOURCE_LUMBER, udg_Load[udg_LoadCount])
    udg_LoadCount = udg_LoadCount + 1
    SetHeroXP(udg_Hero, udg_Load[udg_LoadCount], false)
    udg_LoadCount = udg_LoadCount + 1
    udg_QG_QuestCompleted = udg_Load[udg_LoadCount]
    udg_EX_Rate = 0.10 * I2R(udg_QG_QuestCompleted)
    udg_EX_Rate = udg_EX_Rate + 1.00
    bj_forLoopBIndex = 1
    bj_forLoopBIndexEnd = 12
    loop
        exitwhen bj_forLoopBIndex > bj_forLoopBIndexEnd
        udg_LoadCount = udg_LoadCount + 1
        udg_AS_AbilityLVL[GetForLoopIndexB()] = udg_Load[udg_LoadCount]
        bj_forLoopBIndex = bj_forLoopBIndex + 1
    endloop
    bj_forLoopBIndex = 1
    bj_forLoopBIndexEnd = 12
    loop
        exitwhen bj_forLoopBIndex > bj_forLoopBIndexEnd
        udg_LoadCount = udg_LoadCount + 1
        udg_AS_AbilityEXP[GetForLoopIndexB()] = udg_Load[udg_LoadCount]
        bj_forLoopBIndex = bj_forLoopBIndex + 1
    endloop
    bj_forLoopBIndex = 1
    bj_forLoopBIndexEnd = 12
    loop
        exitwhen bj_forLoopBIndex > bj_forLoopBIndexEnd
        udg_LoadCount = udg_LoadCount + 1
        udg_AS_AbilityStudied[GetForLoopIndexB()] = udg_Load[udg_LoadCount]
        bj_forLoopBIndex = bj_forLoopBIndex + 1
    endloop
    udg_Point = GetRectCenter(gg_rct_Trees_Leave)
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = 4
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        udg_LoadCount = udg_LoadCount + 1
        CreateItemLoc(udg_SaveLoad_Item[udg_Load[udg_LoadCount]], udg_Point)
        udg_LoadedItem[GetForLoopIndexA()] = GetLastCreatedItem()
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
    RemoveLocation(udg_Point)
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = 4
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        udg_LoadCount = udg_LoadCount + 1
        SetItemUserData(udg_LoadedItem[GetForLoopIndexA()], udg_Load[udg_LoadCount])
        UnitAddItemSwapped(udg_LoadedItem[GetForLoopIndexA()], udg_Hero)
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
    udg_LoadCount = udg_LoadCount + 1
    udg_EM_TargetCV = udg_Load[udg_LoadCount]
    ConditionalTriggerExecute(gg_trg_CodeGen_Load_3)
    DestroyTrigger(GetTriggeringTrigger())
endfunction

function InitTrig_CodeGen_Load_2
    gg_trg_CodeGen_Load_2 = CreateTrigger()
    TriggerAddAction(gg_trg_CodeGen_Load_2, function Trig_CodeGen_Load_2_Actions)
endfunction

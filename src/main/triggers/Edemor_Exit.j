trigger gg_trg_Edemor_Exit = null




function Trig_Edemor_Exit_Actions
    DisableTrigger(gg_trg_Keeper_Look)
    RemoveUnit(udg_AS_Effect10Unit)
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = 2
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        RemoveUnit(udg_AntiCheatUnit[GetForLoopIndexA()])
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
    if udg_AS_Effect2 then
        udg_AS_Effect2 = false
        udg_ChanceCrit = udg_ChanceCrit - 10.00
    endif
    if udg_AS_Effect11 then
        udg_AS_Effect11 = false
        udg_ChanceBlock = udg_ChanceBlock - 20.00
        DestroyEffectBJ(udg_AS_Effect11SE)
        SetUnitVertexColorBJ(udg_Arct, 100.00, 100.00, 100, 0)
    endif
    if udg_Dead then
        udg_Dead = false
        udg_Point = GetRectCenter(gg_rct_Edemium_Leave)
        SetUnitPositionLoc(udg_Arct, udg_Point)
        ReviveHeroLoc(udg_Arct, udg_Point, false)
        RemoveLocation(udg_Point)
        udg_Camera = gg_cam_Camera_Portal_Room
        SetDayNightModels("DNCLordaeronTerrain.mdx", "DNCLordaeronUnit.mdx")
        DisableTrigger(gg_trg_Camera_Tree)
        EnableTrigger(gg_trg_Camera_Fix)
        CameraSetupApplyForPlayer(true, udg_Camera, Player(0), 0)
        SelectUnitSingle(udg_Arct)
        udg_UnitGroup = GetUnitsInRectOfPlayer(gg_rct_Arena_Pick, Player(11))
        ForGroupBJ(udg_UnitGroup, function RemoveEnumUnit)
        DestroyGroup(udg_UnitGroup)
        CreateItemLoc(0x4930304C, udg_Point)
        UnitAddItemSwapped(GetLastCreatedItem(), udg_Arct)
    endif
    SetUnitLifePercentBJ(udg_Arct, 100)
    SetUnitManaPercentBJ(udg_Arct, 100)
    UnitRemoveBuffsBJ(bj_REMOVEBUFFS_ALL, udg_Arct)
    DisableTrigger(gg_trg_Edemium_Hero_Dies)
    SetPlayerAbilityAvailableBJ(false, 0x41303138, Player(0))
    SetPlayerAbilityAvailableBJ(false, 0x41303537, Player(0))
    SetPlayerAbilityAvailableBJ(false, 0x41303530, Player(0))
    SetPlayerAbilityAvailableBJ(false, 0x41303147, Player(0))
    SetPlayerAbilityAvailableBJ(false, 0x41303555, Player(0))
    DisableTrigger(gg_trg_Combo_Ability_Use)
    LeaderboardDisplayBJ(false, udg_CO_ComboBoard)
    EnumItemsInRectBJ(gg_rct_Arena_Pick, function RemoveEnumItem)
    DisableTrigger(gg_trg_Creep_Kill)
    DisableTrigger(gg_trg_Armor_Use)
    DisableTrigger(gg_trg_Talisman_Use)
    EnableTrigger(gg_trg_Artefactorium_Creep_Kill)
    EnableTrigger(gg_trg_Artefactorium_Damage)
    ConditionalTriggerExecute(gg_trg_Music_Castle)
    SetCameraBoundsToRect(gg_rct_Camera_Bound_Portal)
    udg_Camera = gg_cam_Camera_Portal_Room
    DisableTrigger(gg_trg_Camera_Hero)
    DisableTrigger(gg_trg_Effect_6_Periodic)
    DestroyEffectBJ(udg_CO_Effect6Sweep[1])
    DestroyEffectBJ(udg_CO_Effect6Sweep[2])
    udg_CO_Effect6Power = 0
    UnitRemoveAbilityBJ(0x4130334B, udg_Arct)
    udg_Point = GetUnitLoc(gg_unit_h00V_0063)
    SetTerrainTypeBJ(udg_Point, 0x56737470, -1, 10, 1)
    RemoveLocation(udg_Point)
    EnablePreSelect(false, false)
    ModifyHeroStat(bj_HEROSTAT_STR, udg_Arct, bj_MODIFYMETHOD_SUB, udg_AS_Effect9Count2)
    ModifyHeroStat(bj_HEROSTAT_AGI, udg_Arct, bj_MODIFYMETHOD_SUB, udg_AS_Effect9Count2)
    ModifyHeroStat(bj_HEROSTAT_INT, udg_Arct, bj_MODIFYMETHOD_SUB, udg_AS_Effect9Count2)
    udg_AS_Effect9Count2 = 0
    udg_ARTInteger[4] = 0
    udg_EM_EncounterChance = 0
    DisableTrigger(gg_trg_Follower_Movement)
    ForGroupBJ(udg_FollowersGroup, function RemoveEnumUnit)
    GroupClear(udg_FollowersGroup)
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = 4
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        udg_ER_Creeps[GetForLoopIndexA()] = 0
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
    udg_AS_Effect10 = false
    udg_ER_Reward = 0
endfunction

function InitTrig_Edemor_Exit
    gg_trg_Edemor_Exit = CreateTrigger()
    TriggerAddAction(gg_trg_Edemor_Exit, function Trig_Edemor_Exit_Actions)
endfunction

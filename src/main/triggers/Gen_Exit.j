trigger gg_trg_Gen_Exit = null

function Trig_Gen_Exit_Conditions returns boolean
    return GetClickedButtonBJ() == udg_LeaveButton
endfunction
















function Trig_Gen_Exit_Func050A
    if GetDestructableTypeId(GetEnumDestructable()) != 0x42303131 and GetDestructableTypeId(GetEnumDestructable()) != 0x4230304A then
        RemoveDestructable(GetEnumDestructable())
    endif
endfunction


function Trig_Gen_Exit_Actions
    udg_D_Point1 = GetRectCenter(gg_rct_Edemium_Leave)
    SetUnitPositionLocFacingBJ(udg_Arct, udg_D_Point1, 0.00)
    RemoveLocation(udg_D_Point1)
    udg_D_Point1 = GetRectCenter(gg_rct_Dungeon_Exit)
    SetUnitPositionLoc(udg_D_Exit, udg_D_Point1)
    RemoveLocation(udg_D_Point1)
    udg_D_Pick = GetUnitsOfTypeIdAll(0x6830304C)
    ForGroupBJ(udg_D_Pick, function RemoveEnumUnit)
    DestroyGroup(udg_D_Pick)
    udg_D_Pick = GetUnitsOfTypeIdAll(0x6830304D)
    ForGroupBJ(udg_D_Pick, function RemoveEnumUnit)
    DestroyGroup(udg_D_Pick)
    udg_D_Pick = GetUnitsOfTypeIdAll(0x68303054)
    ForGroupBJ(udg_D_Pick, function RemoveEnumUnit)
    DestroyGroup(udg_D_Pick)
    udg_D_Pick = GetUnitsOfTypeIdAll(0x68303038)
    ForGroupBJ(udg_D_Pick, function RemoveEnumUnit)
    DestroyGroup(udg_D_Pick)
    udg_D_Pick = GetUnitsOfPlayerAll(Player(11))
    ForGroupBJ(udg_D_Pick, function RemoveEnumUnit)
    DestroyGroup(udg_D_Pick)
    udg_D_Pick = GetUnitsInRectOfPlayer(gg_rct_Dungeon, Player(PLAYER_NEUTRAL_PASSIVE))
    ForGroupBJ(udg_D_Pick, function RemoveEnumUnit)
    DestroyGroup(udg_D_Pick)
    udg_D_Pick = GetUnitsOfTypeIdAll(0x6E726174)
    ForGroupBJ(udg_D_Pick, function RemoveEnumUnit)
    DestroyGroup(udg_D_Pick)
    udg_D_Pick = GetUnitsInRectOfPlayer(gg_rct_Pick_Zone, Player(0))
    ForGroupBJ(udg_D_Pick, function RemoveEnumUnit)
    DestroyGroup(udg_D_Pick)
    udg_D_Pick = GetUnitsInRectOfPlayer(gg_rct_Dungeon, Player(1))
    GroupRemoveUnitSimple(gg_unit_h00N_0045, udg_D_Pick)
    ForGroupBJ(udg_D_Pick, function RemoveEnumUnit)
    DestroyGroup(udg_D_Pick)
    udg_D_Pick = GetUnitsInRectOfPlayer(gg_rct_Boss_3_Zone, Player(PLAYER_NEUTRAL_PASSIVE))
    ForGroupBJ(udg_D_Pick, function RemoveEnumUnit)
    DestroyGroup(udg_D_Pick)
    udg_D_Pick = GetUnitsInRectOfPlayer(gg_rct_Boss_3_Zone, Player(1))
    ForGroupBJ(udg_D_Pick, function RemoveEnumUnit)
    DestroyGroup(udg_D_Pick)
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = 3
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        RemoveUnit(udg_Secrets_Rune[GetForLoopIndexA()])
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = 2
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        RemoveUnit(udg_AntiCheatUnit[GetForLoopIndexA()])
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
    DestroyTimerDialogBJ(GetLastCreatedTimerDialogBJ())
    EnumItemsInRectBJ(gg_rct_Dungeon, function RemoveEnumItem)
    EnumItemsInRectBJ(gg_rct_Boss_3_Zone, function RemoveEnumItem)
    EnumItemsInRectBJ(gg_rct_Boss_2_Zone, function RemoveEnumItem)
    EnumItemsInRectBJ(gg_rct_Boss_Zone, function RemoveEnumItem)
    EnumDestructablesInRectAll(gg_rct_Dungeon, function Trig_Gen_Exit_Func050A)
    DisableTrigger(gg_trg_Camera_Hero)
    DisableTrigger(gg_trg_Camera_Boss)
    SetCameraBoundsToRect(gg_rct_Camera_Bound_Portal)
    EnableTrigger(gg_trg_Camera_Fix)
    DisableTrigger(gg_trg_Camera_Angle_Increase)
    DisableTrigger(gg_trg_Camera_Angle_Decrease)
    DisableTrigger(gg_trg_Camera_Increase)
    DisableTrigger(gg_trg_Camera_Decrease)
    EnableTrigger(gg_trg_Effect_6_Periodic)
    ConditionalTriggerExecute(gg_trg_Music_Castle)
    UnitRemoveAbilityBJ(0x4176756C, udg_Arct)
    CameraSetupApplyForPlayer(true, gg_cam_Camera_Portal, Player(0), 0)
    CinematicFadeBJ(bj_CINEFADETYPE_FADEIN, 1.50, "ReplaceableTextures\\CameraMasks\\Black_mask.blp", 100.00, 100.00, 100.00, 0)
    ClearTextMessagesBJ(GetPlayersAll())
    DestroyEffectBJ(udg_CO_Effect6Sweep[1])
    DestroyEffectBJ(udg_CO_Effect6Sweep[2])
    udg_CO_Effect6Power = 0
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
    if udg_ART[13] > 0 then
        udg_ARTInteger[3] = udg_ARTInteger[3] + 1
        if udg_ARTInteger[3] == 3 then
            udg_ARTInteger[3] = 0
            udg_RandomNumber = GetRandomInt(1, 3)
            if udg_RandomNumber == 1 then
                ModifyHeroStat(bj_HEROSTAT_STR, udg_Arct, bj_MODIFYMETHOD_ADD, 1 * udg_ART[13])
            else
                if udg_RandomNumber == 2 then
                    ModifyHeroStat(bj_HEROSTAT_AGI, udg_Arct, bj_MODIFYMETHOD_ADD, 1 * udg_ART[13])
                else
                    ModifyHeroStat(bj_HEROSTAT_INT, udg_Arct, bj_MODIFYMETHOD_ADD, 1 * udg_ART[13])
                endif
            endif
        endif
    endif
    if udg_Dead then
        udg_Dead = false
        udg_Point = GetUnitLoc(GetTriggerUnit())
        ReviveHeroLoc(udg_Arct, udg_Point, false)
        RemoveLocation(udg_Point)
        udg_EX_LevelUp = 0
        if not udg_EM_BossRoom then
            bj_forLoopAIndex = 1
            bj_forLoopAIndexEnd = 4
            loop
                exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
                RemoveItem(UnitItemInSlotBJ(udg_Arct, GetForLoopIndexA()))
                bj_forLoopAIndex = bj_forLoopAIndex + 1
            endloop
            UnitAddItemByIdSwapped(0x4930304C, udg_Arct)
        else
            udg_Point = GetRectCenter(gg_rct_Boss_Zone_1)
            SetTerrainTypeBJ(udg_Point, 0x51647272, -1, 6, 1)
            RemoveLocation(udg_Point)
            bj_forLoopAIndex = 1
            bj_forLoopAIndexEnd = 5
            loop
                exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
                udg_Point = GetRandomLocInRect(gg_rct_Boss_Zone_1)
                SetTerrainTypeBJ(udg_Point, 0x58626C6D, -1, 2, 0)
                RemoveLocation(udg_Point)
                bj_forLoopAIndex = bj_forLoopAIndex + 1
            endloop
        endif
    else
        if not udg_EM_Encounter then
            if udg_EX_LevelUp > 0 then
                bj_forLoopAIndex = 1
                bj_forLoopAIndexEnd = udg_EX_LevelUp
                loop
                    exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
                    udg_RandomNumber = GetRandomInt(1, 3)
                    if udg_RandomNumber == 1 then
                        udg_Target = gg_unit_h012_0011
                        ModifyHeroStat(bj_HEROSTAT_STR, udg_Arct, bj_MODIFYMETHOD_ADD, 1)
                    else
                        if udg_RandomNumber == 2 then
                            udg_Target = gg_unit_h012_0012
                            ModifyHeroStat(bj_HEROSTAT_AGI, udg_Arct, bj_MODIFYMETHOD_ADD, 1)
                        else
                            udg_Target = gg_unit_h012_0013
                            ModifyHeroStat(bj_HEROSTAT_INT, udg_Arct, bj_MODIFYMETHOD_ADD, 1)
                        endif
                    endif
                    udg_AugmentValue = GetUnitUserData(udg_Target)
                    udg_AugmentLevel[udg_AugmentValue] = udg_AugmentLevel[udg_AugmentValue] + 1
                    udg_Point = GetUnitLoc(udg_Target)
                    DestroyTextTagBJ(udg_GiftText[udg_AugmentValue])
                    CreateTextTagLocBJ(I2S(udg_AugmentLevel[udg_AugmentValue]), udg_Point, 150.00, 10, 100, 100, 100, 0)
                    udg_GiftText[udg_AugmentValue] = GetLastCreatedTextTag()
                    RemoveLocation(udg_Point)
                    udg_AugmentPrice = udg_AugmentCost[udg_AugmentValue]
                    udg_AugmentCost[udg_AugmentValue] = udg_AugmentCost[udg_AugmentValue] + 10
                    bj_forLoopAIndex = bj_forLoopAIndex + 1
                endloop
                udg_EX_LevelUp = 0
            endif
            if GetUnitUserData(udg_EM_Target) == 7 or GetUnitUserData(udg_EM_Target) == 71 or GetUnitUserData(udg_EM_Target) == 72 or GetUnitUserData(udg_EM_Target) == 73 or GetUnitUserData(udg_EM_Target) == 74 or GetUnitUserData(udg_EM_Target) == 5 then
                udg_QG_Count[2] = udg_QG_Count[2] + 1
                ConditionalTriggerExecute(gg_trg_QG_Change_Text)
                SetUnitUserData(udg_EM_Target, 8)
                udg_Point = GetUnitLoc(udg_EM_Target)
                AddSpecialEffectLocBJ(udg_Point, "war3mapImported\\Pearlescence.mdl")
                RemoveLocation(udg_Point)
            endif
        endif
    endif
    udg_EM_BossRoom = false
    SetUnitLifePercentBJ(udg_Arct, 100)
    SetUnitManaPercentBJ(udg_Arct, 100)
    if R2I(udg_RewardDustReal) > 0 then
        udg_RewardDustReal = udg_RewardDustReal * udg_DifficultyRate
        udg_RewardDustReal = udg_RewardDustReal * udg_EX_Rate
        AdjustPlayerStateBJ(R2I(udg_RewardDustReal), Player(0), PLAYER_STATE_RESOURCE_GOLD)
        udg_RewardDustReal = 0.00
    endif
    DisableTrigger(gg_trg_Escape_Dialog_Dummy)
    DisableTrigger(gg_trg_Tile_Damage)
    DisableTrigger(gg_trg_Combo_Ability_Use)
    DisableTrigger(gg_trg_Creep_Kill)
    DisableTrigger(gg_trg_Armor_Use)
    DisableTrigger(gg_trg_Talisman_Use)
    DisableTrigger(gg_trg_Scroll_Periodic)
    DisableTrigger(gg_trg_Chest_Unlock)
    DisableTrigger(gg_trg_Trap_Periodic)
    EnableTrigger(gg_trg_Artefactorium_Creep_Kill)
    EnableTrigger(gg_trg_Artefactorium_Damage)
    DisableTrigger(gg_trg_Secret_Search)
    DisableTrigger(gg_trg_Boss_Creep_Spawn)
    DisableTrigger(gg_trg_Boss_III_Creep_Spawn)
    DisableTrigger(gg_trg_Boss_III_Portal_Spawn)
    DisableTrigger(gg_trg_Boss_III_Puke_Rain)
    DisableTrigger(gg_trg_Boss_III_Phase_2_Init)
    DisableTrigger(gg_trg_Boss_III_Phase_3_Init)
    DisableTrigger(gg_trg_Boss_III_Puke_Rain_Init)
    DisableTrigger(gg_trg_Boss_III_Puke_Rain)
    DisableTrigger(gg_trg_Effect_6_Periodic)
    DisableTrigger(gg_trg_Follower_Movement)
    DisableTrigger(gg_trg_Dungeon_Cold)
    DisableTrigger(gg_trg_Dungeon_Cold_Text)
    DisableTrigger(gg_trg_Dungeon_Cold_Hearth)
    DisableTrigger(gg_trg_Dungeon_Dark)
    DisableTrigger(gg_trg_Dungeon_Dark_Periodic)
    DisableTrigger(gg_trg_Dungeon_Battle_Portal)
    DisableTrigger(gg_trg_Dungeon_Deadly)
    ForGroupBJ(udg_FollowersGroup, function RemoveEnumUnit)
    GroupClear(udg_FollowersGroup)
    DestroyTimerDialogBJ(udg_DungeonDarkTimerWindow)
    ShowTextTagForceBJ(false, udg_DungeonColdText, bj_FORCE_PLAYER[0])
    UnitRemoveAbilityBJ(0x41303348, udg_Arct)
    RemoveUnit(udg_AS_Effect10Unit)
    if udg_MeditationLogic then
        udg_MeditationLogic = false
        AddUnitAnimationPropertiesBJ(false, "gold", udg_Arct)
        SetUnitMoveSpeed(udg_Arct, GetUnitDefaultMoveSpeed(udg_Arct))
        SetUnitTurnSpeedBJ(udg_Arct, 1.00)
        DestroyEffectBJ(udg_MeditationEffect)
        DisableTrigger(gg_trg_Meditation_Heal)
        DisableTrigger(gg_trg_Meditation_Cast)
        DisableTrigger(gg_trg_Meditation_Turn_Off)
    endif
    if udg_SprintLogic then
        udg_SprintLogic = false
        IssueImmediateOrderBJ(udg_Arct, "manashieldoff")
        DisableTrigger(gg_trg_Sprint_Energy)
    endif
    ModifyHeroStat(bj_HEROSTAT_STR, udg_Arct, bj_MODIFYMETHOD_SUB, udg_AS_Effect9Count2)
    ModifyHeroStat(bj_HEROSTAT_AGI, udg_Arct, bj_MODIFYMETHOD_SUB, udg_AS_Effect9Count2)
    ModifyHeroStat(bj_HEROSTAT_INT, udg_Arct, bj_MODIFYMETHOD_SUB, udg_AS_Effect9Count2)
    udg_AS_Effect9Count2 = 0
    udg_ARTInteger[4] = 0
    EnableWeatherEffect(GetLastCreatedWeatherEffect(), false)
    SetPlayerAbilityAvailableBJ(false, 0x41303138, Player(0))
    SetPlayerAbilityAvailableBJ(false, 0x41303537, Player(0))
    SetPlayerAbilityAvailableBJ(false, 0x41303530, Player(0))
    SetPlayerAbilityAvailableBJ(false, 0x41303147, Player(0))
    SetPlayerAbilityAvailableBJ(false, 0x41303555, Player(0))
    UnitRemoveAbilityBJ(0x4130335A, udg_Arct)
    UnitRemoveAbilityBJ(0x4130334B, udg_Arct)
    DestroyFogModifier(GetLastCreatedFogModifier())
    FogEnableOff()
    FogMaskEnableOff()
    CreateFogModifierRectBJ(true, Player(0), FOG_OF_WAR_VISIBLE, GetPlayableMapRect())
    SetDayNightModels("DNCLordaeronTerrain.mdx", "DNCLordaeronUnit.mdx")
    SetTerrainFogExBJ(0, 1100.00, 15000.00, 0.50, 0.00, 20.00, 100)
    LeaderboardDisplayBJ(false, udg_CO_ComboBoard)
    udg_AS_Effect10 = false
    udg_EM_EncounterChance = -4
    udg_Training = true
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = 4
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        DestroyEffectBJ(udg_ChestKeyEffect[GetForLoopIndexA()])
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
    UnitRemoveBuffsBJ(bj_REMOVEBUFFS_ALL, udg_Arct)
    SetUnitOwner(udg_Arct, Player(0), false)
    udg_Point = GetRectCenter(gg_rct_Trees_Leave)
    SetUnitFacingToFaceLocTimed(udg_Arct, udg_Point, 0)
    SetUnitMoveSpeed(GetTriggerUnit(), GetUnitDefaultMoveSpeed(GetTriggerUnit()))
    SetUnitTurnSpeedBJ(GetTriggerUnit(), 1.00)
    RemoveLocation(udg_Point)
    CameraSetSmoothingFactorBJ(0.00)
    SelectUnitForPlayerSingle(udg_Arct, Player(0))
    EnablePreSelect(false, false)
    AddSpecialEffectTargetUnitBJ("origin", udg_Arct, "Abilities\\Spells\\Human\\ReviveHuman\\ReviveHuman.mdl")
    DestroyEffectBJ(GetLastCreatedEffectBJ())
    udg_Transparent = 100.00
    MultiboardSetItemValueBJ(udg_AttributesBoard, 1, 1, "Очки навыков: " + I2S(udg_AS_Points))
    EnableTrigger(gg_trg_Edemium_Transparent)
    ExecuteFunc("Autosave")
endfunction

function InitTrig_Gen_Exit
    gg_trg_Gen_Exit = CreateTrigger()
    TriggerRegisterDialogEventBJ(gg_trg_Gen_Exit, udg_LeaveDialog)
    TriggerAddCondition(gg_trg_Gen_Exit, Condition(function Trig_Gen_Exit_Conditions))
    TriggerAddAction(gg_trg_Gen_Exit, function Trig_Gen_Exit_Actions)
endfunction

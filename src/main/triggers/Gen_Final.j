trigger gg_trg_Gen_Final = null

function Trig_Gen_Final_Func003Func001A
    udg_ChestKeyOwner[GetForLoopIndexB()] = GetEnumUnit()
    AddSpecialEffectTargetUnitBJ("chest", GetEnumUnit(), "war3mapImported\\LootEFFECT.mdx")
    udg_ChestKeyEffect[GetForLoopIndexB()] = GetLastCreatedEffectBJ()
    GroupRemoveUnitSimple(GetEnumUnit(), udg_D_Pick)
endfunction

function Trig_Gen_Final_Func007Func001A
    udg_D_Point1 = GetUnitLoc(GetEnumUnit())
    udg_D_Point2 = OffsetLocation(udg_D_Point1, GetRandomReal(0, 150.00), GetRandomReal(0, 150.00))
    CreateNUnitsAtLoc(1, 0x68303044, Player(0), udg_D_Point2, bj_UNIT_FACING)
    udg_Secrets_Rune[GetForLoopIndexA()] = GetLastCreatedUnit()
    RemoveLocation(udg_D_Point1)
    RemoveLocation(udg_D_Point2)
    GroupRemoveUnitSimple(GetEnumUnit(), udg_D_Pick)
endfunction

function Trig_Gen_Final_Func011A
    if GetDestructableTypeId(GetEnumDestructable()) != 0x42303156 or GetDestructableTypeId(GetEnumDestructable()) != 0x42303053 or GetDestructableTypeId(GetEnumDestructable()) != 0x4230314B or GetDestructableTypeId(GetEnumDestructable()) != 0x4230314C or GetDestructableTypeId(GetEnumDestructable()) != 0x4230315A or GetDestructableTypeId(GetEnumDestructable()) != 0x42303159 or GetDestructableTypeId(GetEnumDestructable()) != 0x42303231 then
        SetDestructableInvulnerableBJ(GetEnumDestructable(), true)
        if GetDestructableTypeId(GetEnumDestructable()) == 0x42303134 then
            udg_D_Point1 = GetDestructableLoc(GetEnumDestructable())
            RemoveDestructable(GetEnumDestructable())
            CreateNUnitsAtLoc(1, 0x6E303049, Player(PLAYER_NEUTRAL_PASSIVE), udg_D_Point1, bj_UNIT_FACING)
            RemoveLocation(udg_D_Point1)
        endif
    endif
endfunction

function Trig_Gen_Final_Func012A
    if GetDestructableTypeId(GetEnumDestructable()) == 0x42303156 or GetDestructableTypeId(GetEnumDestructable()) == 0x42303053 or GetDestructableTypeId(GetEnumDestructable()) == 0x4230314B or GetDestructableTypeId(GetEnumDestructable()) == 0x4230314C or GetDestructableTypeId(GetEnumDestructable()) == 0x4230315A or GetDestructableTypeId(GetEnumDestructable()) == 0x42303159 or GetDestructableTypeId(GetEnumDestructable()) == 0x42303231 then
        SetDestructableInvulnerableBJ(GetEnumDestructable(), false)
    endif
endfunction



function Trig_Gen_Final_Actions
    udg_D_Pick = GetUnitsInRectOfPlayer(gg_rct_Dungeon, Player(11))
    bj_forLoopBIndex = 1
    bj_forLoopBIndexEnd = udg_D_Chests + 2
    loop
        exitwhen bj_forLoopBIndex > bj_forLoopBIndexEnd
        ForGroupBJ(GetRandomSubGroup(1, udg_D_Pick), function Trig_Gen_Final_Func003Func001A)
        bj_forLoopBIndex = bj_forLoopBIndex + 1
    endloop
    DestroyGroup(udg_D_Pick)
    udg_D_Pick = GetUnitsOfTypeIdAll(0x6830304D)
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = GetRandomInt(1, 2 + 1 * udg_ART[17])
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        ForGroupBJ(GetRandomSubGroup(1, udg_D_Pick), function Trig_Gen_Final_Func007Func001A)
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
    DestroyGroup(udg_D_Pick)
    EnableTrigger(gg_trg_Secret_Search)
    EnumDestructablesInRectAll(gg_rct_Dungeon, function Trig_Gen_Final_Func011A)
    EnumDestructablesInRectAll(gg_rct_Dungeon, function Trig_Gen_Final_Func012A)
    udg_D_Point1 = GetUnitLoc(udg_D_CellNumber[0])
    SetUnitPositionLoc(udg_Arct, udg_D_Point1)
    RemoveLocation(udg_D_Point1)
    udg_D_Pick = GetUnitsOfTypeIdAll(0x6830304D)
    ForGroupBJ(udg_D_Pick, function RemoveEnumUnit)
    DestroyGroup(udg_D_Pick)
    udg_D_Pick = GetUnitsOfTypeIdAll(0x68303054)
    ForGroupBJ(udg_D_Pick, function RemoveEnumUnit)
    DestroyGroup(udg_D_Pick)
    udg_CameraDistance = 1400
    EnableTrigger(gg_trg_Camera_Hero)
    EnableTrigger(gg_trg_Camera_Angle_Increase)
    EnableTrigger(gg_trg_Camera_Angle_Decrease)
    EnableTrigger(gg_trg_Camera_Increase)
    EnableTrigger(gg_trg_Camera_Decrease)
    EnableTrigger(gg_trg_Escape_Initiate)
    ConditionalTriggerExecute(gg_trg_Music_Edemium)
    CinematicFadeBJ(bj_CINEFADETYPE_FADEOUT, 0.00, "ReplaceableTextures\\CameraMasks\\Black_mask.blp", 0, 0, 0, 0)
    udg_CO_CustomValue = udg_CO_CustomValue + 1
    udg_Training = false
    SetPlayerHandicapBJ(Player(11), 100.00 * I2R(udg_Difficulty))
    SetUnitLifePercentBJ(udg_Arct, 100)
    SetUnitManaPercentBJ(udg_Arct, 100)
    EnableTrigger(gg_trg_Edemium_Hero_Dies)
    EnableTrigger(gg_trg_Creep_Kill)
    EnableTrigger(gg_trg_Armor_Use)
    EnableTrigger(gg_trg_Talisman_Use)
    EnableTrigger(gg_trg_Chest_Unlock)
    DisableTrigger(gg_trg_Artefactorium_Creep_Kill)
    DisableTrigger(gg_trg_Artefactorium_Damage)
    ConditionalTriggerExecute(gg_trg_Gen_Creeps_Skills)
    SetDayNightModels("DNCLordaeronTerrain.mdx", "DNCLordaeronUnit.mdx")
    DestroyFogModifier(GetLastCreatedFogModifier())
    FogEnableOn()
    FogMaskEnableOn()
    CreateFogModifierRectBJ(false, Player(0), FOG_OF_WAR_MASKED, gg_rct_Dungeon)
    LeaderboardDisplayBJ(true, udg_CO_ComboBoard)
    ClearTextMessagesBJ(GetPlayersAll())
    SetPlayerAbilityAvailableBJ(true, 0x41303138, Player(0))
    SetPlayerAbilityAvailableBJ(true, 0x41303537, Player(0))
    SetPlayerAbilityAvailableBJ(true, 0x41303530, Player(0))
    SetPlayerAbilityAvailableBJ(true, 0x41303147, Player(0))
    SetPlayerAbilityAvailableBJ(true, 0x41303555, Player(0))
    EnableTrigger(gg_trg_Meditation_Cast)
    udg_Point = GetRectCenter(gg_rct_WhosYourDaddy)
    CreateNUnitsAtLoc(1, 0x68666F6F, Player(0), udg_Point, bj_UNIT_FACING)
    udg_AntiCheatUnit[1] = GetLastCreatedUnit()
    CreateNUnitsAtLoc(1, 0x686B6E69, Player(10), udg_Point, bj_UNIT_FACING)
    udg_AntiCheatUnit[2] = GetLastCreatedUnit()
    RemoveLocation(udg_Point)
    udg_Point = GetRectCenter(gg_rct_Artefactorium_Spawn)
    CreateNUnitsAtLoc(1, 0x68303039, Player(11), udg_Point, bj_UNIT_FACING)
    UnitAddAbilityBJ(udg_DifficultyDamage[udg_Difficulty], GetLastCreatedUnit())
    UnitAddAbilityBJ(udg_DifficultySpeed[udg_Difficulty], GetLastCreatedUnit())
    RemoveLocation(udg_Point)
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = 24
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        udg_AS_AbilityEXP_Base[GetForLoopIndexA()] = udg_AS_AbilityEXP[GetForLoopIndexA()]
        udg_AS_AbilityLVL_Base[GetForLoopIndexA()] = udg_AS_AbilityLVL[GetForLoopIndexA()]
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
    udg_AS_AbilityCountLVL_Base = udg_AS_AbilityCountLVL
    udg_AS_Points_Base = udg_AS_Points
    udg_EX_Level_Base = GetHeroLevel(udg_Arct)
    udg_EX_Exp_Base = GetHeroXP(udg_Arct)
    ConditionalTriggerExecute(gg_trg_Gen_Events)
    SetCameraBoundsToRect(gg_rct_Dungeon_Camera)
    CameraSetSmoothingFactor(10.00)
    PauseAllUnitsBJ(true)
    EnablePreSelect(true, true)
    StartTimerBJ(udg_D_TimerFinal, false, 2.50)
endfunction

function InitTrig_Gen_Final
    gg_trg_Gen_Final = CreateTrigger()
    TriggerAddAction(gg_trg_Gen_Final, function Trig_Gen_Final_Actions)
endfunction

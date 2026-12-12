trigger gg_trg_Edemor_Start = null

function Trig_Edemor_Start_Actions
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = 24
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        udg_AS_AbilityEXP_Base[bj_forLoopAIndex] = udg_AS_AbilityEXP[bj_forLoopAIndex]
        udg_AS_AbilityLVL_Base[bj_forLoopAIndex] = udg_AS_AbilityLVL[bj_forLoopAIndex]
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
    udg_AS_AbilityCountLVL_Base = udg_AS_AbilityCountLVL
    udg_AS_Points_Base = udg_AS_Points
    udg_EX_Level_Base = GetHeroLevel(udg_Arct)
    udg_EX_Exp_Base = GetHeroXP(udg_Arct)
    SetCameraBoundsToRect(bj_mapInitialPlayableArea)
    AddItemToStock(gg_unit_h00V_0063, 0x49303158, 0, 1)
    AddItemToStock(gg_unit_h00V_0063, 0x49303159, 0, 1)
    AddItemToStock(gg_unit_h00V_0063, 0x4930315A, 0, 1)
    AddItemToStock(gg_unit_h00V_0063, 0x49303230, 0, 1)
    udg_Point = GetRectCenter(gg_rct_Arena_Enter)
    SetUnitPositionLoc(udg_Arct, udg_Point)
    RemoveLocation(udg_Point)
    udg_Point = GetRectCenter(gg_rct_Artefactorium_Spawn)
    CreateNUnitsAtLoc(1, 0x68303039, Player(11), udg_Point, bj_UNIT_FACING)
    UnitAddAbilityBJ(udg_DifficultyDamage[udg_Difficulty], bj_lastCreatedUnit)
    UnitAddAbilityBJ(udg_DifficultySpeed[udg_Difficulty], bj_lastCreatedUnit)
    RemoveLocation(udg_Point)
    ShowUnitShow(gg_unit_h00V_0063)
    SetUnitVertexColorBJ(gg_unit_h00V_0063, 100, 100, 100, 0.00)
    QueueUnitAnimation(gg_unit_h00V_0063, "stand")
    udg_Point = GetUnitLoc(gg_unit_h00V_0063)
    AddSpecialEffectLocBJ(udg_Point, "war3mapImported\\StompRed.mdx")
    DestroyEffect(bj_lastCreatedEffect)
    RemoveLocation(udg_Point)
    EnableTrigger(gg_trg_Creep_Kill)
    EnableTrigger(gg_trg_Armor_Use)
    EnableTrigger(gg_trg_Talisman_Use)
    DisableTrigger(gg_trg_Artefactorium_Creep_Kill)
    SetPlayerHandicapBJ(Player(11), 100.00 * I2R(udg_Difficulty))
    ClearTextMessagesBJ(bj_FORCE_ALL_PLAYERS)
    SetPlayerAbilityAvailable(Player(0), 0x41303138, true)
    SetPlayerAbilityAvailable(Player(0), 0x41303537, true)
    SetPlayerAbilityAvailable(Player(0), 0x41303530, true)
    SetPlayerAbilityAvailable(Player(0), 0x41303147, false)
    SetPlayerAbilityAvailable(Player(0), 0x41303555, false)
    LeaderboardDisplay(udg_CO_ComboBoard, true)
    EnablePreSelect(true, true)
    udg_Point = GetRectCenter(gg_rct_WhosYourDaddy)
    CreateNUnitsAtLoc(1, 0x68666F6F, Player(0), udg_Point, bj_UNIT_FACING)
    udg_AntiCheatUnit[1] = bj_lastCreatedUnit
    CreateNUnitsAtLoc(1, 0x686B6E69, Player(10), udg_Point, bj_UNIT_FACING)
    udg_AntiCheatUnit[2] = bj_lastCreatedUnit
    RemoveLocation(udg_Point)
    CinematicFadeBJ(bj_CINEFADETYPE_FADEIN, 2.00, "ReplaceableTextures\\CameraMasks\\Black_mask.blp", 0, 0, 0, 0)
endfunction

function InitTrig_Edemor_Start
    gg_trg_Edemor_Start = CreateTrigger()
    TriggerAddAction(gg_trg_Edemor_Start, function Trig_Edemor_Start_Actions)
endfunction

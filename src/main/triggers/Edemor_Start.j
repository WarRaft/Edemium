trigger gg_trg_Edemor_Start = null

function Trig_Edemor_Start_Actions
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
    SetCameraBoundsToRect(GetPlayableMapRect())
    AddItemToStockBJ(0x49303158, gg_unit_h00V_0063, 0, 1)
    AddItemToStockBJ(0x49303159, gg_unit_h00V_0063, 0, 1)
    AddItemToStockBJ(0x4930315A, gg_unit_h00V_0063, 0, 1)
    AddItemToStockBJ(0x49303230, gg_unit_h00V_0063, 0, 1)
    udg_Point = GetRectCenter(gg_rct_Arena_Enter)
    SetUnitPositionLoc(udg_Arct, udg_Point)
    RemoveLocation(udg_Point)
    udg_Point = GetRectCenter(gg_rct_Artefactorium_Spawn)
    CreateNUnitsAtLoc(1, 0x68303039, Player(11), udg_Point, bj_UNIT_FACING)
    UnitAddAbilityBJ(udg_DifficultyDamage[udg_Difficulty], GetLastCreatedUnit())
    UnitAddAbilityBJ(udg_DifficultySpeed[udg_Difficulty], GetLastCreatedUnit())
    RemoveLocation(udg_Point)
    ShowUnitShow(gg_unit_h00V_0063)
    SetUnitVertexColorBJ(gg_unit_h00V_0063, 100, 100, 100, 0.00)
    QueueUnitAnimationBJ(gg_unit_h00V_0063, "stand")
    udg_Point = GetUnitLoc(gg_unit_h00V_0063)
    AddSpecialEffectLocBJ(udg_Point, "war3mapImported\\StompRed.mdx")
    DestroyEffectBJ(GetLastCreatedEffectBJ())
    RemoveLocation(udg_Point)
    EnableTrigger(gg_trg_Creep_Kill)
    EnableTrigger(gg_trg_Armor_Use)
    EnableTrigger(gg_trg_Talisman_Use)
    DisableTrigger(gg_trg_Artefactorium_Creep_Kill)
    SetPlayerHandicapBJ(Player(11), 100.00 * I2R(udg_Difficulty))
    ClearTextMessagesBJ(GetPlayersAll())
    SetPlayerAbilityAvailableBJ(true, 0x41303138, Player(0))
    SetPlayerAbilityAvailableBJ(true, 0x41303537, Player(0))
    SetPlayerAbilityAvailableBJ(true, 0x41303530, Player(0))
    SetPlayerAbilityAvailableBJ(false, 0x41303147, Player(0))
    SetPlayerAbilityAvailableBJ(false, 0x41303555, Player(0))
    LeaderboardDisplayBJ(true, udg_CO_ComboBoard)
    EnablePreSelect(true, true)
    udg_Point = GetRectCenter(gg_rct_WhosYourDaddy)
    CreateNUnitsAtLoc(1, 0x68666F6F, Player(0), udg_Point, bj_UNIT_FACING)
    udg_AntiCheatUnit[1] = GetLastCreatedUnit()
    CreateNUnitsAtLoc(1, 0x686B6E69, Player(10), udg_Point, bj_UNIT_FACING)
    udg_AntiCheatUnit[2] = GetLastCreatedUnit()
    RemoveLocation(udg_Point)
    CinematicFadeBJ(bj_CINEFADETYPE_FADEIN, 2.00, "ReplaceableTextures\\CameraMasks\\Black_mask.blp", 0, 0, 0, 0)
endfunction

function InitTrig_Edemor_Start
    gg_trg_Edemor_Start = CreateTrigger()
    TriggerAddAction(gg_trg_Edemor_Start, function Trig_Edemor_Start_Actions)
endfunction

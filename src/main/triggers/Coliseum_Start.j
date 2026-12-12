trigger gg_trg_Coliseum_Start = null

function Trig_Coliseum_Start_Actions
    udg_CS_Reward = 5
    udg_CS_RewardReal = 5.00
    udg_CS_TargetPower = 0
    udg_CS_Round = 1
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
    SetPlayerHandicapBJ(Player(11), 100.00 * I2R(udg_Difficulty))
    SetPlayerAbilityAvailable(Player(0), 0x41303138, true)
    SetPlayerAbilityAvailable(Player(0), 0x41303537, true)
    SetPlayerAbilityAvailable(Player(0), 0x41303530, true)
    EnablePreSelect(true, true)
    LeaderboardDisplay(udg_CO_ComboBoard, true)
    udg_Point = GetRectCenter(gg_rct_Artefactorium_Spawn)
    CreateNUnitsAtLoc(1, 0x68303039, Player(11), udg_Point, bj_UNIT_FACING)
    UnitAddAbilityBJ(udg_DifficultyDamage[udg_Difficulty], bj_lastCreatedUnit)
    UnitAddAbilityBJ(udg_DifficultySpeed[udg_Difficulty], bj_lastCreatedUnit)
    RemoveLocation(udg_Point)
    EnableTrigger(gg_trg_Camera_Hero)
    DisableTrigger(gg_trg_Camera_Fix)
    EnableTrigger(gg_trg_Camera_Angle_Increase)
    EnableTrigger(gg_trg_Camera_Angle_Decrease)
    EnableTrigger(gg_trg_Camera_Increase)
    EnableTrigger(gg_trg_Camera_Decrease)
    EnableTrigger(gg_trg_Edemium_Hero_Dies)
    EnableTrigger(gg_trg_Armor_Use)
    EnableTrigger(gg_trg_Talisman_Use)
    UnitRemoveAbility(gg_unit_n006_0028, 0x41303644)
    UnitAddAbility(gg_unit_n006_0028, 0x41303643)
    ShowUnit(gg_unit_n006_0028, false)
    StartTimerBJ(udg_CS_Timer, false, 3.00)
    CameraSetSmoothingFactor(1.00)
    udg_CS_KeeperBool = false
    udg_CameraDistance = 1400
    udg_CameraAngle = 300
    udg_CameraTurn = 130.00
endfunction

function InitTrig_Coliseum_Start
    gg_trg_Coliseum_Start = CreateTrigger()
    TriggerAddAction(gg_trg_Coliseum_Start, function Trig_Coliseum_Start_Actions)
endfunction

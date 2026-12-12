trigger gg_trg_Gen_Boss = null

function Trig_Gen_Boss_Actions
    udg_Training = false
    SetPlayerHandicapBJ(Player(11), 100.00 * I2R(udg_Difficulty))
    SetUnitLifePercentBJ(udg_Arct, 100)
    SetUnitManaPercentBJ(udg_Arct, 100)
    EnableTrigger(gg_trg_Edemium_Hero_Dies)
    EnableTrigger(gg_trg_Creep_Kill)
    DisableTrigger(gg_trg_Artefactorium_Creep_Kill)
    DisableTrigger(gg_trg_Artefactorium_Damage)
    EnableTrigger(gg_trg_Camera_Angle_Increase)
    EnableTrigger(gg_trg_Camera_Angle_Decrease)
    EnableTrigger(gg_trg_Camera_Increase)
    EnableTrigger(gg_trg_Camera_Decrease)
    EnableTrigger(gg_trg_Armor_Use)
    EnableTrigger(gg_trg_Talisman_Use)
    udg_CustomValues = 1
    LeaderboardDisplayBJ(true, udg_CO_ComboBoard)
    ClearTextMessagesBJ(GetPlayersAll())
    SetPlayerAbilityAvailableBJ(true, 0x41303138, Player(0))
    SetPlayerAbilityAvailableBJ(true, 0x41303537, Player(0))
    SetPlayerAbilityAvailableBJ(true, 0x41303530, Player(0))
    SetPlayerAbilityAvailableBJ(false, 0x41303147, Player(0))
    SetPlayerAbilityAvailableBJ(false, 0x41303555, Player(0))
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
    udg_D_Point1 = GetRectCenter(gg_rct_Boss_Spawn)
    if udg_EM_BossCreate[1] then
        udg_EM_BossCreate[1] = false
        CreateNUnitsAtLoc(1, 0x6E30304C, Player(11), udg_D_Point1, bj_UNIT_FACING)
        SetUnitUserData(GetLastCreatedUnit(), 111)
        PlayMusic("/Edemium/MusicBoss1.mp3")
        EnableTrigger(gg_trg_Boss_Creep_Spawn)
    else
        if udg_EM_BossCreate[2] then
            udg_EM_BossCreate[2] = false
            RemoveLocation(udg_D_Point1)
            udg_D_Point1 = GetRectCenter(gg_rct_Boss_2_Spawn)
            CreateNUnitsAtLoc(1, 0x6E303047, Player(11), udg_D_Point1, bj_UNIT_FACING)
            SetUnitUserData(GetLastCreatedUnit(), 222)
            PlayMusic("/Edemium/MusicBoss2.mp3")
            EnableTrigger(gg_trg_Boss_Creep_Spawn)
            DisableTrigger(gg_trg_Boss_II_Channel_Periodic)
            DisableTrigger(gg_trg_Boss_II_Channel_Init)
        else
            if udg_EM_BossCreate[3] then
                udg_EM_BossCreate[3] = false
                RemoveLocation(udg_D_Point1)
                udg_D_Point1 = GetRectCenter(gg_rct_Boss_3_Spawn)
                CreateNUnitsAtLoc(1, 0x6E303038, Player(11), udg_D_Point1, bj_UNIT_FACING)
                SetUnitUserData(GetLastCreatedUnit(), 333)
                SetUnitFlyHeightBJ(GetLastCreatedUnit(), -220.00, 1.00)
                PlayMusic("/Edemium/MusicBoss3.mp3")
            endif
        endif
    endif
    IssueTargetOrderBJ(GetLastCreatedUnit(), "attack", udg_Arct)
    RemoveLocation(udg_D_Point1)
    udg_EM_BossUnit = GetLastCreatedUnit()
    CameraSetSmoothingFactorBJ(10.00)
    udg_CameraDistance = 1400
    PauseAllUnitsBJ(true)
    EnablePreSelect(true, true)
    StartTimerBJ(udg_D_TimerFinal, false, 0.30)
endfunction

function InitTrig_Gen_Boss
    gg_trg_Gen_Boss = CreateTrigger()
    TriggerAddAction(gg_trg_Gen_Boss, function Trig_Gen_Boss_Actions)
endfunction

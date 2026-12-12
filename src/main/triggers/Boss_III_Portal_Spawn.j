trigger gg_trg_Boss_III_Portal_Spawn = null

function Trig_Boss_III_Portal_Spawn_Actions
    if udg_Boss3PortalCounter == 0 then
        udg_RandomNumber = GetRandomInt(1, 3)
        if udg_RandomNumber == 1 then
            udg_CO_Point = GetRandomLocInRect(gg_rct_Boss_3_Area_Left)
        else
            if udg_RandomNumber == 2 then
                udg_CO_Point = GetRandomLocInRect(gg_rct_Boss_3_Area_Center)
            else
                udg_CO_Point = GetRandomLocInRect(gg_rct_Boss_3_Area_Right)
            endif
        endif
        CreateNUnitsAtLoc(1, 0x6E303048, Player(PLAYER_NEUTRAL_PASSIVE), udg_CO_Point, bj_UNIT_FACING)
        udg_Boss3PortalCounter = udg_Boss3PortalCounter + 1
        AddSpecialEffectLocBJ(udg_CO_Point, "war3mapImported\\Holy_Heal_Small.mdx")
        DestroyEffectBJ(GetLastCreatedEffectBJ())
        CreateNUnitsAtLoc(1, udg_D_CreepType[GetRandomInt(1, 4)], Player(11), udg_CO_Point, bj_UNIT_FACING)
        IssueTargetOrderBJ(GetLastCreatedUnit(), "attack", udg_Arct)
        SetUnitUserData(GetLastCreatedUnit(), udg_CustomValues)
        RemoveLocation(udg_CO_Point)
    endif
endfunction

function InitTrig_Boss_III_Portal_Spawn
    gg_trg_Boss_III_Portal_Spawn = CreateTrigger()
    DisableTrigger(gg_trg_Boss_III_Portal_Spawn)
    TriggerRegisterTimerEventPeriodic(gg_trg_Boss_III_Portal_Spawn, 15.00)
    TriggerAddAction(gg_trg_Boss_III_Portal_Spawn, function Trig_Boss_III_Portal_Spawn_Actions)
endfunction

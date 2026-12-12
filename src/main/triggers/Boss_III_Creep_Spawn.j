trigger gg_trg_Boss_III_Creep_Spawn = null

function Trig_Boss_III_Creep_Spawn_Actions
    udg_RandomNumber = GetRandomInt(1, 3)
    udg_CustomValues = udg_CustomValues + 1
    if udg_RandomNumber == 1 then
        udg_CO_Point = GetRandomLocInRect(gg_rct_Boss_3_Area_Left)
    else
        if udg_RandomNumber == 2 then
            udg_CO_Point = GetRandomLocInRect(gg_rct_Boss_3_Area_Center)
        else
            udg_CO_Point = GetRandomLocInRect(gg_rct_Boss_3_Area_Right)
        endif
    endif
    CreateNUnitsAtLoc(1, udg_D_CreepType[GetRandomInt(1, 4)], Player(11), udg_CO_Point, bj_UNIT_FACING)
    IssueTargetOrderBJ(GetLastCreatedUnit(), "attack", udg_Arct)
    SetUnitUserData(GetLastCreatedUnit(), udg_CustomValues)
    AddSpecialEffectLocBJ(udg_CO_Point, "war3mapImported\\Holy_Heal_Small.mdx")
    DestroyEffectBJ(GetLastCreatedEffectBJ())
    RemoveLocation(udg_CO_Point)
endfunction

function InitTrig_Boss_III_Creep_Spawn
    gg_trg_Boss_III_Creep_Spawn = CreateTrigger()
    DisableTrigger(gg_trg_Boss_III_Creep_Spawn)
    TriggerRegisterTimerEventPeriodic(gg_trg_Boss_III_Creep_Spawn, 6.00)
    TriggerAddAction(gg_trg_Boss_III_Creep_Spawn, function Trig_Boss_III_Creep_Spawn_Actions)
endfunction

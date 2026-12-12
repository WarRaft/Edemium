trigger gg_trg_Boss_Creep_Spawn = null

function Trig_Boss_Creep_Spawn_Actions
    udg_RandomNumber = GetRandomInt(1, 3)
    udg_CustomValues = udg_CustomValues + 1
    if GetUnitTypeId(udg_EM_BossUnit) == 0x6E30304C then
        if udg_RandomNumber == 1 then
            udg_CO_Point = GetRectCenter(gg_rct_Boss_Creep_Spawn_1)
        else
            if udg_RandomNumber == 2 then
                udg_CO_Point = GetRectCenter(gg_rct_Boss_Creep_Spawn_2)
            else
                udg_CO_Point = GetRectCenter(gg_rct_Boss_Creep_Spawn_3)
            endif
        endif
    else
        if GetUnitTypeId(udg_EM_BossUnit) == 0x6E303047 then
            if udg_RandomNumber == 1 then
                udg_CO_Point = GetRectCenter(gg_rct_Boss_2_Spawn)
            else
                if udg_RandomNumber == 2 then
                    udg_CO_Point = GetRectCenter(gg_rct_Boss_2_Spawn_2)
                else
                    udg_CO_Point = GetRectCenter(gg_rct_Boss_2_Spawn_3)
                endif
            endif
        endif
    endif
    CreateNUnitsAtLoc(1, udg_D_CreepType[GetRandomInt(1, 5)], Player(11), udg_CO_Point, bj_UNIT_FACING)
    SetUnitUserData(GetLastCreatedUnit(), udg_CustomValues)
    IssueTargetOrderBJ(GetLastCreatedUnit(), "attack", udg_Arct)
    RemoveLocation(udg_CO_Point)
    ConditionalTriggerExecute(gg_trg_Gen_Creeps_Skills)
endfunction

function InitTrig_Boss_Creep_Spawn
    gg_trg_Boss_Creep_Spawn = CreateTrigger()
    DisableTrigger(gg_trg_Boss_Creep_Spawn)
    TriggerRegisterTimerEventPeriodic(gg_trg_Boss_Creep_Spawn, 6.00)
    TriggerAddAction(gg_trg_Boss_Creep_Spawn, function Trig_Boss_Creep_Spawn_Actions)
endfunction

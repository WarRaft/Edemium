trigger gg_trg_Creep_Fallen_Spawn = null

function Trig_Creep_Fallen_Spawn_Func001A
    udg_Point = GetUnitLoc(GetEnumUnit())
    udg_Point2 = PolarProjectionBJ(udg_Point, GetRandomReal(100.00, 200.00), GetRandomDirectionDeg())
    CreateNUnitsAtLoc(1, 0x68303133, Player(11), udg_Point2, bj_UNIT_FACING)
    UnitAddAbilityBJ(0x4130354B, GetLastCreatedUnit())
    UnitApplyTimedLifeBJ(1.20, 0x42544C46, GetLastCreatedUnit())
    RemoveLocation(udg_Point)
    RemoveLocation(udg_Point2)
    udg_Point = GetUnitLoc(udg_Arct)
    IssuePointOrderLocBJ(GetLastCreatedUnit(), "carrionswarm", udg_Point)
    RemoveLocation(udg_Point)
endfunction

function Trig_Creep_Fallen_Spawn_Actions
    ForGroupBJ(udg_FallenGroup, function Trig_Creep_Fallen_Spawn_Func001A)
    if CountUnitsInGroup(udg_FallenGroup) == 0 then
        DisableTrigger(GetTriggeringTrigger())
    endif
endfunction

function InitTrig_Creep_Fallen_Spawn
    gg_trg_Creep_Fallen_Spawn = CreateTrigger()
    DisableTrigger(gg_trg_Creep_Fallen_Spawn)
    TriggerRegisterTimerEventPeriodic(gg_trg_Creep_Fallen_Spawn, 0.50)
    TriggerAddAction(gg_trg_Creep_Fallen_Spawn, function Trig_Creep_Fallen_Spawn_Actions)
endfunction

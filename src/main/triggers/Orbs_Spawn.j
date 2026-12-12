trigger gg_trg_Orbs_Spawn = null

function Trig_Orbs_Spawn_Actions
    udg_LightIterations = udg_LightIterations - 1
    if udg_LightIterations > 0 then
        udg_Point = GetUnitLoc(udg_Arct)
        CreateNUnitsAtLoc(1, 0x68303034, Player(0), udg_Point, bj_UNIT_FACING)
        udg_Point2 = PolarProjectionBJ(udg_Point, GetRandomReal(100.00, 120.00), GetRandomReal(0, 360.00))
        IssuePointOrderLocBJ(GetLastCreatedUnit(), "breathoffire", udg_Point2)
        RemoveLocation(udg_Point)
        RemoveLocation(udg_Point2)
    else
        DisableTrigger(GetTriggeringTrigger())
    endif
endfunction

function InitTrig_Orbs_Spawn
    gg_trg_Orbs_Spawn = CreateTrigger()
    DisableTrigger(gg_trg_Orbs_Spawn)
    TriggerRegisterTimerEventPeriodic(gg_trg_Orbs_Spawn, 0.25)
    TriggerAddAction(gg_trg_Orbs_Spawn, function Trig_Orbs_Spawn_Actions)
endfunction

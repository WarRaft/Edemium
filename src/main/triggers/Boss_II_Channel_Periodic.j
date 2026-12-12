trigger gg_trg_Boss_II_Channel_Periodic = null

function Trig_Boss_II_Channel_Periodic_Actions
    udg_Point = GetRectCenter(gg_rct_Boss_2_Zone)
    udg_Point2 = PolarProjectionBJ(udg_Point, 700.00, GetRandomDirectionDeg())
    CreateNUnitsAtLoc(1, 0x68303134, Player(11), udg_Point2, bj_UNIT_FACING)
    SetUnitUserData(GetLastCreatedUnit(), 22)
    UnitAddAbilityBJ(0x4130354B, GetLastCreatedUnit())
    UnitApplyTimedLifeBJ(5.00, 0x42544C46, GetLastCreatedUnit())
    RemoveLocation(udg_Point)
    RemoveLocation(udg_Point2)
    udg_Point = GetUnitLoc(udg_Arct)
    IssuePointOrderLocBJ(GetLastCreatedUnit(), "carrionswarm", udg_Point)
    RemoveLocation(udg_Point)
endfunction

function InitTrig_Boss_II_Channel_Periodic
    gg_trg_Boss_II_Channel_Periodic = CreateTrigger()
    DisableTrigger(gg_trg_Boss_II_Channel_Periodic)
    TriggerRegisterTimerEventPeriodic(gg_trg_Boss_II_Channel_Periodic, 0.50)
    TriggerAddAction(gg_trg_Boss_II_Channel_Periodic, function Trig_Boss_II_Channel_Periodic_Actions)
endfunction

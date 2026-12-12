trigger gg_trg_Trap_Periodic = null

function Trig_Trap_Periodic_Func002A
    if GetUnitTypeId(GetEnumUnit()) == 0x68303057 then
        IssueImmediateOrderBJ(GetEnumUnit(), "roar")
    endif
endfunction

function Trig_Trap_Periodic_Actions
    udg_UnitGroup = GetUnitsOfPlayerAll(Player(1))
    ForGroupBJ(udg_UnitGroup, function Trig_Trap_Periodic_Func002A)
    DestroyGroup(udg_UnitGroup)
endfunction

function InitTrig_Trap_Periodic
    gg_trg_Trap_Periodic = CreateTrigger()
    DisableTrigger(gg_trg_Trap_Periodic)
    TriggerRegisterTimerEventPeriodic(gg_trg_Trap_Periodic, 3.20)
    TriggerAddAction(gg_trg_Trap_Periodic, function Trig_Trap_Periodic_Actions)
endfunction

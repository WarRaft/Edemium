trigger gg_trg_Keeper_Look = null

function Trig_Keeper_Look_Actions
    SetUnitFacingToFaceUnitTimed(gg_unit_n006_0028, udg_Arct, 1.00)
endfunction

function InitTrig_Keeper_Look
    gg_trg_Keeper_Look = CreateTrigger()
    DisableTrigger(gg_trg_Keeper_Look)
    TriggerRegisterTimerEventPeriodic(gg_trg_Keeper_Look, 0.50)
    TriggerAddAction(gg_trg_Keeper_Look, function Trig_Keeper_Look_Actions)
endfunction

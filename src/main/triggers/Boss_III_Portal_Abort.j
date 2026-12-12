trigger gg_trg_Boss_III_Portal_Abort = null

function Trig_Boss_III_Portal_Abort_Actions
    UnitRemoveAbilityBJ(0x41303631, gg_unit_H000_0004)
    DestroyLightningBJ(udg_Boss3PortalEffect)
    DisableTrigger(gg_trg_Boss_III_Portal_Timer)
    DisableTrigger(GetTriggeringTrigger())
endfunction

function InitTrig_Boss_III_Portal_Abort
    gg_trg_Boss_III_Portal_Abort = CreateTrigger()
    DisableTrigger(gg_trg_Boss_III_Portal_Abort)
    TriggerRegisterUnitEvent(gg_trg_Boss_III_Portal_Abort, gg_unit_H000_0004, EVENT_UNIT_ISSUED_TARGET_ORDER)
    TriggerRegisterUnitEvent(gg_trg_Boss_III_Portal_Abort, gg_unit_H000_0004, EVENT_UNIT_ISSUED_POINT_ORDER)
    TriggerRegisterUnitEvent(gg_trg_Boss_III_Portal_Abort, gg_unit_H000_0004, EVENT_UNIT_ISSUED_ORDER)
    TriggerAddAction(gg_trg_Boss_III_Portal_Abort, function Trig_Boss_III_Portal_Abort_Actions)
endfunction

trigger gg_trg_Camera_Fix = null

function Trig_Camera_Fix_Actions
    CameraSetupApplyForceDuration(udg_Camera, true, 0.00)
endfunction

function InitTrig_Camera_Fix
    gg_trg_Camera_Fix = CreateTrigger()
    DisableTrigger(gg_trg_Camera_Fix)
    TriggerRegisterTimerEventPeriodic(gg_trg_Camera_Fix, 0.04)
    TriggerAddAction(gg_trg_Camera_Fix, function Trig_Camera_Fix_Actions)
endfunction

trigger gg_trg_Leave_Hero_Regions = null


function Trig_Leave_Hero_Regions_Actions
    SetCameraBoundsToRect(gg_rct_Camera_Bound_Portal)
    AddUnitAnimationPropertiesBJ(false, "gold", gg_unit_H000_0004)
    udg_Camera = gg_cam_Camera_Portal_Room
    CameraSetupApplyForceDuration(udg_Camera, true, 0.00)
    DisableTrigger(gg_trg_Trees_Choose_ESC)
endfunction

function InitTrig_Leave_Hero_Regions
    gg_trg_Leave_Hero_Regions = CreateTrigger()
    TriggerRegisterLeaveRectSimple(gg_trg_Leave_Hero_Regions, gg_rct_Training)
    TriggerRegisterLeaveRectSimple(gg_trg_Leave_Hero_Regions, gg_rct_Portal)
    TriggerAddCondition(gg_trg_Leave_Hero_Regions, Condition(function IsLeavingUnitArct))
    TriggerAddAction(gg_trg_Leave_Hero_Regions, function Trig_Leave_Hero_Regions_Actions)
endfunction

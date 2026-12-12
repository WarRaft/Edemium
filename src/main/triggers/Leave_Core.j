trigger gg_trg_Leave_Core = null


function Trig_Leave_Core_Actions
    SetCameraBoundsToRect(gg_rct_Camera_Bounds_Workshop)
    udg_Camera = gg_cam_Camera_Workshop
    CameraSetupApplyForceDuration(udg_Camera, true, 0.00)
    EnableTrigger(gg_trg_Item_Pickup)
    DisableTrigger(gg_trg_Core_Item_Pickup)
    if udg_AutosaveBool then
        udg_AutosaveBool = false
        EnableTrigger(gg_trg_Core_Autosave)
        udg_Autosave = GetPlayerState(Player(0), PLAYER_STATE_RESOURCE_GOLD)
        SetPlayerStateBJ(Player(0), PLAYER_STATE_RESOURCE_GOLD, 15000)
    endif
    ClearTextMessagesBJ(bj_FORCE_ALL_PLAYERS)
endfunction

function InitTrig_Leave_Core
    gg_trg_Leave_Core = CreateTrigger()
    TriggerRegisterLeaveRectSimple(gg_trg_Leave_Core, gg_rct_Workshop_Core)
    TriggerAddCondition(gg_trg_Leave_Core, Condition(function IsLeavingUnitArct))
    TriggerAddAction(gg_trg_Leave_Core, function Trig_Leave_Core_Actions)
endfunction

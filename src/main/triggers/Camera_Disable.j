trigger gg_trg_Camera_Disable = null

function Trig_Camera_Disable_Actions
    DisableTrigger(gg_trg_Camera_Fix)
    DisableTrigger(gg_trg_Camera_Hero)
    DisableTrigger(gg_trg_Camera_Tree)
    SetCameraBoundsToRectForPlayerBJ(Player(0), bj_mapInitialPlayableArea)
    CameraSetupApplyForceDuration(gg_cam_Center, true, 0.00)
endfunction

function InitTrig_Camera_Disable
    gg_trg_Camera_Disable = CreateTrigger()
    TriggerRegisterPlayerChatEvent(gg_trg_Camera_Disable, Player(0), "cd", true)
    TriggerAddAction(gg_trg_Camera_Disable, function Trig_Camera_Disable_Actions)
endfunction

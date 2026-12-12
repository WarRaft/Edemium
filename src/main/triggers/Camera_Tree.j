trigger gg_trg_Camera_Tree = null

function Trig_Camera_Tree_Actions
    PanCameraToTimed(GetLocationX(udg_TargetPoint), GetLocationY(udg_TargetPoint), 0.32)
    SetCameraFieldForPlayer(Player(0), CAMERA_FIELD_TARGET_DISTANCE, I2R(udg_CameraDistance), 0.32)
    SetCameraFieldForPlayer(Player(0), CAMERA_FIELD_ANGLE_OF_ATTACK, I2R(udg_CameraAngle), 0.32)
    SetCameraFieldForPlayer(Player(0), CAMERA_FIELD_ROTATION, 90.00, 0.32)
endfunction

function InitTrig_Camera_Tree
    gg_trg_Camera_Tree = CreateTrigger()
    DisableTrigger(gg_trg_Camera_Tree)
    TriggerRegisterTimerEventPeriodic(gg_trg_Camera_Tree, 0.04)
    TriggerAddAction(gg_trg_Camera_Tree, function Trig_Camera_Tree_Actions)
endfunction

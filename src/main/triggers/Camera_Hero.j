trigger gg_trg_Camera_Hero = null

function Trig_Camera_Hero_Actions
    SetCameraTargetController(udg_Arct, 0, 0, false)
    SetCameraFieldForPlayer(Player(0), CAMERA_FIELD_TARGET_DISTANCE, I2R(udg_CameraDistance), 0.32)
    SetCameraFieldForPlayer(Player(0), CAMERA_FIELD_ANGLE_OF_ATTACK, I2R(udg_CameraAngle), 0.32)
    SetCameraFieldForPlayer(Player(0), CAMERA_FIELD_ROTATION, udg_CameraTurn, 0.32)
endfunction

function InitTrig_Camera_Hero
    gg_trg_Camera_Hero = CreateTrigger()
    DisableTrigger(gg_trg_Camera_Hero)
    TriggerRegisterTimerEventPeriodic(gg_trg_Camera_Hero, 0.32)
    TriggerAddAction(gg_trg_Camera_Hero, function Trig_Camera_Hero_Actions)
endfunction

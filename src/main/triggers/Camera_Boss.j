trigger gg_trg_Camera_Boss = null

function Trig_Camera_Boss_Actions
    SetCameraTargetController(udg_Arct, 0, 0, false)
    SetCameraFieldForPlayer(Player(0), CAMERA_FIELD_TARGET_DISTANCE, I2R(udg_CameraDistance), 0.32)
    SetCameraFieldForPlayer(Player(0), CAMERA_FIELD_ANGLE_OF_ATTACK, 316.00, 0.32)
    udg_Point = GetUnitLoc(udg_Arct)
    udg_Point2 = GetUnitLoc(udg_EM_BossUnit)
    SetCameraFieldForPlayer(Player(0), CAMERA_FIELD_ROTATION, AngleBetweenPoints(udg_Point, udg_Point2), 0.32)
    RemoveLocation(udg_Point)
    RemoveLocation(udg_Point2)
endfunction

function InitTrig_Camera_Boss
    gg_trg_Camera_Boss = CreateTrigger()
    DisableTrigger(gg_trg_Camera_Boss)
    TriggerRegisterTimerEventPeriodic(gg_trg_Camera_Boss, 0.04)
    TriggerAddAction(gg_trg_Camera_Boss, function Trig_Camera_Boss_Actions)
endfunction

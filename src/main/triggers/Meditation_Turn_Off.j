trigger gg_trg_Meditation_Turn_Off = null

function Trig_Meditation_Turn_Off_Actions
    udg_MeditationLogic = false
    AddUnitAnimationPropertiesBJ(false, "gold", gg_unit_H000_0004)
    SetUnitMoveSpeed(GetTriggerUnit(), GetUnitDefaultMoveSpeed(GetTriggerUnit()))
    SetUnitTurnSpeedBJ(GetTriggerUnit(), 1.00)
    DestroyEffectBJ(udg_MeditationEffect)
    DisableTrigger(gg_trg_Meditation_Heal)
    SetPlayerAbilityAvailableBJ(true, 0x41303555, Player(0))
    SetPlayerAbilityAvailableBJ(true, 0x41303147, Player(0))
    EnableTrigger(gg_trg_Camera_Hero)
    EnableTrigger(gg_trg_Camera_Angle_Increase)
    EnableTrigger(gg_trg_Camera_Angle_Decrease)
    EnableTrigger(gg_trg_Camera_Increase)
    EnableTrigger(gg_trg_Camera_Decrease)
    DisableTrigger(GetTriggeringTrigger())
endfunction

function InitTrig_Meditation_Turn_Off
    gg_trg_Meditation_Turn_Off = CreateTrigger()
    DisableTrigger(gg_trg_Meditation_Turn_Off)
    TriggerRegisterUnitEvent(gg_trg_Meditation_Turn_Off, gg_unit_H000_0004, EVENT_UNIT_ISSUED_TARGET_ORDER)
    TriggerRegisterUnitEvent(gg_trg_Meditation_Turn_Off, gg_unit_H000_0004, EVENT_UNIT_ISSUED_POINT_ORDER)
    TriggerAddAction(gg_trg_Meditation_Turn_Off, function Trig_Meditation_Turn_Off_Actions)
endfunction

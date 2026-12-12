trigger gg_trg_Meditation_Turn_Off = null

function Trig_Meditation_Turn_Off_Actions
    udg_MeditationLogic = false
    AddUnitAnimationProperties(gg_unit_H000_0004, "gold", false)
    SetUnitMoveSpeed(GetTriggerUnit(), GetUnitDefaultMoveSpeed(GetTriggerUnit()))
    SetUnitTurnSpeed(GetTriggerUnit(), 1.00)
    DestroyEffect(udg_MeditationEffect)
    DisableTrigger(gg_trg_Meditation_Heal)
    SetPlayerAbilityAvailable(Player(0), 0x41303555, true)
    SetPlayerAbilityAvailable(Player(0), 0x41303147, true)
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

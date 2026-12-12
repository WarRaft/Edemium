trigger gg_trg_Camera_Angle_Increase = null

function Trig_Camera_Angle_Increase_Actions
    if R2I(udg_CameraTurn) < 360 then
        udg_CameraTurn = udg_CameraTurn + 20.00
    endif
endfunction

function InitTrig_Camera_Angle_Increase
    gg_trg_Camera_Angle_Increase = CreateTrigger()
    DisableTrigger(gg_trg_Camera_Angle_Increase)
    TriggerRegisterPlayerKeyEventBJ(gg_trg_Camera_Angle_Increase, Player(0), bj_KEYEVENTTYPE_DEPRESS, bj_KEYEVENTKEY_RIGHT)
    TriggerAddAction(gg_trg_Camera_Angle_Increase, function Trig_Camera_Angle_Increase_Actions)
endfunction

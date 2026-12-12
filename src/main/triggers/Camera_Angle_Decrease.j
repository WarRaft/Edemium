trigger gg_trg_Camera_Angle_Decrease = null

function Trig_Camera_Angle_Decrease_Actions
    if R2I(udg_CameraTurn) > 0 then
        udg_CameraTurn = udg_CameraTurn - 20.00
    endif
endfunction

function InitTrig_Camera_Angle_Decrease
    gg_trg_Camera_Angle_Decrease = CreateTrigger()
    DisableTrigger(gg_trg_Camera_Angle_Decrease)
    TriggerRegisterPlayerKeyEventBJ(gg_trg_Camera_Angle_Decrease, Player(0), bj_KEYEVENTTYPE_DEPRESS, bj_KEYEVENTKEY_LEFT)
    TriggerAddAction(gg_trg_Camera_Angle_Decrease, function Trig_Camera_Angle_Decrease_Actions)
endfunction

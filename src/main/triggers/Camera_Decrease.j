trigger gg_trg_Camera_Decrease = null

function Trig_Camera_Decrease_Actions
    if udg_CameraDistance > udg_CameraMin then
        udg_CameraDistance = udg_CameraDistance - 100
    endif
endfunction

function InitTrig_Camera_Decrease
    gg_trg_Camera_Decrease = CreateTrigger()
    DisableTrigger(gg_trg_Camera_Decrease)
    TriggerRegisterPlayerKeyEventBJ(gg_trg_Camera_Decrease, Player(0), bj_KEYEVENTTYPE_DEPRESS, bj_KEYEVENTKEY_UP)
    TriggerAddAction(gg_trg_Camera_Decrease, function Trig_Camera_Decrease_Actions)
endfunction
